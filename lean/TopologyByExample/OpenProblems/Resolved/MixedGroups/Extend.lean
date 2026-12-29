/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Run

/-!
# Extension of characters over a well-ordered family of equations

A prescribed value on a new cyclic subgroup extends an old character
whenever it respects the relations with the old domain. At limit stages
compactness of the circle preserves every coordinate already fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

variable {G I : Type} [AddCommGroup G]

/-- Assign one value modulo an old subgroup. -/
theorem extend_value (H : AddSubgroup G) (x : G) (u : UnitAddCircle)
    (χ : G →+ UnitAddCircle) (h : ∀ q : ℤ, q • x ∈ H → q • x = 0 ∧ q • u = 0) :
    ∃ ψ : G →+ UnitAddCircle, (∀ y ∈ H, ψ y = χ y) ∧ ψ x = u := by
  let π := QuotientAddGroup.mk' H
  have hr : Wallace.RespectsRelations (fun _ : Fin 1 ↦ π x)
      (fun _ ↦ u - χ x) := by
    rw [Wallace.respectsRelations_iff]
    intro c hc
    simp only [Finset.univ_unique, Finset.sum_singleton] at hc ⊢
    rw [← map_zsmul] at hc
    obtain ⟨hx, hu⟩ := h _ (QuotientAddGroup.eq_zero_iff _ |>.mp hc)
    rw [smul_sub, hu, ← map_zsmul, hx, map_zero, sub_zero]
  obtain ⟨ρ, hρ⟩ := Wallace.exists_character_of_respectsRelations _ _ hr
  refine ⟨ρ.comp π + χ, fun y hy ↦ ?_, ?_⟩
  · have he : π y = 0 := (QuotientAddGroup.eq_zero_iff _).mpr hy
    rw [AddMonoidHom.add_apply, AddMonoidHom.comp_apply, he, map_zero, zero_add]
  · rw [AddMonoidHom.add_apply, AddMonoidHom.comp_apply, hρ 0, sub_add_cancel]

/-- Any pointwise eventually prescribed character values are realized jointly. -/
theorem extend_stable [LinearOrder I] [Nonempty I] (f : I → G →+ UnitAddCircle) :
    ∃ ψ : G →+ UnitAddCircle,
      ∀ (g : G) (z : UnitAddCircle), (∀ᶠ i in atTop, f i g = z) → ψ g = z := by
  let p := Ultrafilter.of (atTop : Filter I)
  let u (g : G) := lim (p.map (fun i ↦ f i g) : Filter UnitAddCircle)
  have hu (g : G) : Tendsto (fun i ↦ f i g) p (𝓝 (u g)) :=
    (p.map (fun i ↦ f i g)).le_nhds_lim
  let ψ : G →+ UnitAddCircle := {
    toFun := u
    map_zero' := tendsto_nhds_unique (hu 0) (by simp)
    map_add' := fun x y ↦ tendsto_nhds_unique (hu (x + y)) (by
      simpa using (hu x).add (hu y)) }
  refine ⟨ψ, fun g z h ↦ tendsto_nhds_unique (hu g) ?_⟩
  exact tendsto_const_nhds.congr' ((h.filter_mono (Ultrafilter.of_le _)).mono fun _ h ↦ h.symm)

/-- A triangular family. Each equation uses terms in its old subgroup and
one new generator, independent modulo that subgroup up to its own order. -/
structure System (I G : Type) [LinearOrder I] [AddCommGroup G] where
  /-- The exponent of the sequence, with zero allowed. -/
  m : I → ℕ
  /-- Normalized terms. -/
  s : I → ℕ → G
  /-- The proposed limits. -/
  e : I → G
  /-- Guarded subgroup before adjoining the proposed limit. -/
  H : I → AddSubgroup G
  mem : ∀ i n, s i n ∈ H i
  monotone : ∀ ⦃i j⦄, i < j → H i ⊔ AddSubgroup.zmultiples (e i) ≤ H j
  free : ∀ i (q : ℤ), q • e i ∈ H i → (m i : ℤ) ∣ q
  fresh : ∀ i, e i ∉ H i
  kill : ∀ i, m i • e i = 0
  kill_seq : ∀ i n, m i • s i n = 0

variable [LinearOrder I]

namespace System

variable (A : System I G)

/-- The subgroup reached just after solving a given equation. -/
def reach (i : I) : AddSubgroup G := A.H i ⊔ AddSubgroup.zmultiples (A.e i)

/-- A subgroup accounting for the first stage where any of its elements
becomes a combination involving a newly adjoined limit. -/
def Closed (B : AddSubgroup G) : Prop :=
  ∀ i, (∃ b ∈ B, b ∈ A.reach i ∧ b ∉ A.H i) →
    A.e i ∈ B ∧ ∀ n, A.s i n ∈ B

theorem mem_reach (i : I) : A.e i ∈ A.reach i :=
  (le_sup_right : AddSubgroup.zmultiples (A.e i) ≤ A.reach i)
    (AddSubgroup.mem_zmultiples _)

theorem solve_one {B : AddSubgroup G} (hB : A.Closed B) (i : I)
    (hi : A.e i ∉ B) (χ : G →+ UnitAddCircle) (p : Ultrafilter ℕ) :
    ∃ ψ : G →+ UnitAddCircle, (∀ y ∈ B ⊔ A.H i, ψ y = χ y) ∧
      Tendsto (ψ ∘ A.s i) p (𝓝 (ψ (A.e i))) := by
  let u := lim (p.map (χ ∘ A.s i) : Filter UnitAddCircle)
  have ht : Tendsto (χ ∘ A.s i) p (𝓝 u) := (p.map _).le_nhds_lim
  have hu : A.m i • u = 0 := by
    apply tendsto_nhds_unique (ht.const_smul (A.m i))
    simp [← map_nsmul, A.kill_seq]
  have hd (q : ℤ) (hq : q • A.e i ∈ B ⊔ A.H i) : (A.m i : ℤ) ∣ q := by
    obtain ⟨b, hb, a, ha, he⟩ := AddSubgroup.mem_sup.mp hq
    apply A.free
    have hbr : b ∈ A.reach i := by
      rw [eq_sub_of_add_eq he]
      exact (A.reach i).sub_mem ((A.reach i).zsmul_mem (A.mem_reach i) _)
        ((le_sup_left : A.H i ≤ A.reach i) ha)
    have hb' : b ∈ A.H i := by_contra fun hn ↦ hi (hB i ⟨_, hb, hbr, hn⟩).1
    rw [← he]
    exact (A.H i).add_mem hb' ha
  obtain ⟨ψ, hψ, hval⟩ := extend_value (B ⊔ A.H i) (A.e i) u χ (by
    intro q hq
    obtain ⟨k, rfl⟩ := hd q hq
    rw [mul_comm, mul_smul, mul_smul, natCast_zsmul, natCast_zsmul, A.kill, hu,
      smul_zero, smul_zero]
    exact ⟨rfl, rfl⟩)
  refine ⟨ψ, hψ, ?_⟩
  rw [hval]
  exact ht.congr fun n ↦ (hψ _ ((le_sup_right : A.H i ≤ B ⊔ A.H i) (A.mem i n))).symm


theorem covered {B : AddSubgroup G} (hB : A.Closed B) (i : I)
    (hi : A.e i ∈ B) : ∀ n, A.s i n ∈ B :=
  (hB i ⟨_, hi, A.mem_reach i, A.fresh i⟩).2

end System

end TopologyByExample.OpenProblems.Resolved.MixedGroups
