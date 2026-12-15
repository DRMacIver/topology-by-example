/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Order.WellQuasiOrder
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A locally compact space of cardinality `𝔠` and weight above `𝔠`

Let `μ` be the least cardinal with `𝔠 < 2 ^ μ`, so `2 ^ κ ≤ 𝔠` for every `κ < μ`, and let `Lvl` be
the initial ordinal of `μ`. A node is a real label `r` together with a height `w : Lvl` and a
binary sequence on the levels below `w`. Nodes are ordered by extension within the same label, so
the nodes form `𝔠` binary trees of height `μ`; there are `𝔠` nodes.

The open sets are the empty set and the upper sets whose complement is partially well-ordered.
An increasing chain of open sets stabilises, so the space is Noetherian: every subset is compact
and the space is locally compact. For each branch `b : Lvl → Bool` of the tree labelled `0`, the
nodes on `b` form a lower partially well-ordered set, so its complement `U b` is open, and
different branches give different sets. A compact open set is a finite union of members of any
basis, so a basis of cardinality at most `𝔠` would give at most `𝔠` compact open sets, while there
are `2 ^ μ > 𝔠` sets `U b`.

The declarations are in the namespace `TopologyByExample.PwoUpperSetTree`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.PwoUpperSetTree

open Cardinal Set Topology TopologicalSpace

/-- The least cardinal `κ` with `𝔠 < 2 ^ κ`. -/
noncomputable def mu : Cardinal.{0} := sInf {κ : Cardinal.{0} | 𝔠 < 2 ^ κ}

theorem continuum_lt_two_power_mu : 𝔠 < 2 ^ mu :=
  csInf_mem (s := {κ : Cardinal.{0} | 𝔠 < 2 ^ κ}) ⟨𝔠, cantor 𝔠⟩

theorem two_power_le_of_lt_mu {κ : Cardinal.{0}} (h : κ < mu) : 2 ^ κ ≤ 𝔠 :=
  not_lt.1 (notMem_of_lt_csInf h (OrderBot.bddBelow _))

theorem mu_le_continuum : mu ≤ 𝔠 := csInf_le' (cantor 𝔠)

theorem aleph0_le_mu : ℵ₀ ≤ mu := by
  by_contra h
  have h2 : (2 : Cardinal) ^ mu < ℵ₀ :=
    power_lt_aleph0 (by simp) (not_le.1 h)
  exact absurd (continuum_lt_two_power_mu.trans h2) (not_lt.2 aleph0_le_continuum)

/-- The levels of the trees: the initial ordinal of `mu`. -/
abbrev Lvl : Type := mu.ord.ToType

theorem mk_lvl : #Lvl = mu := mk_ord_toType mu

theorem mk_Iio_lt_mu (w : Lvl) : #(Iio w) < mu := by
  have := mk_Iio_lt w (by rw [mk_lvl, Ordinal.type_toType])
  rwa [mk_lvl] at this

/-- A node: a tree label, a height, and a branch code vanishing from the height on. -/
structure Node where
  /-- The tree the node lies in. -/
  lab : ℝ
  /-- The height of the node. -/
  len : Lvl
  /-- The branch code of the node. -/
  code : Lvl → Bool
  /-- The code vanishes from the height on. -/
  vanish : ∀ v, len ≤ v → code v = false

/-- The order of the trees: `a ≤ b` when `b` extends `a` in the same tree. -/
instance : Preorder Node where
  le a b := a.lab = b.lab ∧ a.len ≤ b.len ∧ ∀ v < a.len, a.code v = b.code v
  le_refl _ := ⟨rfl, le_rfl, fun _ _ => rfl⟩
  le_trans _ _ _ hab hbc := ⟨hab.1.trans hbc.1, hab.2.1.trans hbc.2.1,
    fun v hv => (hab.2.2 v hv).trans (hbc.2.2 v (lt_of_lt_of_le hv hab.2.1))⟩

/-- The open sets: the empty set and the upper sets with partially well-ordered complement. -/
instance : TopologicalSpace Node where
  IsOpen U := U = ∅ ∨ (IsUpperSet U ∧ Uᶜ.IsPWO)
  isOpen_univ := Or.inr ⟨isUpperSet_univ, by rw [compl_univ]; exact isPWO_empty⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hU, hU'⟩
    · exact Or.inl (empty_inter V)
    rcases hV with rfl | ⟨hV, hV'⟩
    · exact Or.inl (inter_empty U)
    exact Or.inr ⟨hU.inter hV, by rw [compl_inter]; exact hU'.union hV'⟩
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, U ≠ ∅
    · obtain ⟨U, hUS, hU⟩ := h
      obtain ⟨-, hU'⟩ := (hS U hUS).resolve_left hU
      refine Or.inr ⟨isUpperSet_sUnion fun V hV => ?_,
        hU'.mono (compl_subset_compl.2 (subset_sUnion_of_mem hUS))⟩
      rcases hS V hV with rfl | ⟨hV, -⟩
      · exact isUpperSet_empty
      · exact hV
    · push Not at h
      exact Or.inl (sUnion_eq_empty.2 h)

theorem isOpen_iff {U : Set Node} : IsOpen U ↔ U = ∅ ∨ (IsUpperSet U ∧ Uᶜ.IsPWO) := Iff.rfl

theorem isUpperSet_of_isOpen {U : Set Node} (hU : IsOpen U) : IsUpperSet U := by
  rcases isOpen_iff.1 hU with rfl | ⟨h, -⟩
  · exact isUpperSet_empty
  · exact h

/-- Increasing chains of open sets stabilise. -/
instance : NoetherianSpace Node := by
  rw [NoetherianSpace, wellFoundedGT_iff_monotone_chain_condition']
  intro a
  by_contra! h
  choose g hg hlt using h
  have hx : ∀ n, ∃ x, x ∈ (a (g n) : Set Node) ∧ x ∉ (a n : Set Node) := fun n => by
    obtain ⟨x, hx1, hx2⟩ := exists_mem_notMem_of_lt (hlt n)
    exact ⟨x, hx1, hx2⟩
  choose x hxg hxn using hx
  have hN : (a (g 0) : Set Node).Nonempty := ⟨x 0, hxg 0⟩
  have hpwo : ((a (g 0) : Set Node))ᶜ.IsPWO :=
    ((isOpen_iff.1 (a (g 0)).isOpen).resolve_left hN.ne_empty).2
  obtain ⟨φ, hφ⟩ := hpwo.exists_monotone_subseq (f := fun n => x (g 0 + n)) fun n hn =>
    hxn (g 0 + n) (a.monotone (Nat.le_add_right (g 0) n) hn)
  have h1 : x (g 0 + φ 0) ≤ x (g 0 + φ (g (g 0 + φ 0))) := hφ (Nat.zero_le _)
  have h2 := isUpperSet_of_isOpen (a _).isOpen h1 (hxg _)
  exact hxn _ (a.monotone (le_trans (φ.strictMono.id_le _) (Nat.le_add_left _ _)) h2)

theorem locallyCompactSpace : LocallyCompactSpace Node :=
  ⟨fun _ n hn => ⟨n, hn, subset_rfl, NoetherianSpace.isCompact n⟩⟩

/-- The label of a node and its code below its height. -/
def trunc (x : Node) : ℝ × Σ w : Lvl, (Iio w → Bool) := (x.lab, ⟨x.len, fun v => x.code v⟩)

theorem trunc_injective : Function.Injective trunc := by
  rintro ⟨r, w, c, hc⟩ ⟨r', w', c', hc'⟩ h
  simp only [trunc, Prod.mk.injEq] at h
  obtain ⟨rfl, h⟩ := h
  obtain ⟨rfl, h⟩ := Sigma.mk.inj_iff.1 h
  have h := eq_of_heq h
  have : c = c' := by
    funext v
    by_cases hv : v < w
    · exact congrFun h ⟨v, hv⟩
    · rw [hc v (not_lt.1 hv), hc' v (not_lt.1 hv)]
  subst this
  rfl

theorem mk_sigma_le : #(Σ w : Lvl, (Iio w → Bool)) ≤ 𝔠 := by
  rw [mk_sigma]
  calc (sum fun w : Lvl => #(Iio w → Bool)) ≤ sum fun _ : Lvl => 𝔠 :=
        sum_le_sum _ _ fun w => by
          rw [← power_def, mk_bool]
          exact two_power_le_of_lt_mu (mk_Iio_lt_mu w)
    _ = #Lvl * 𝔠 := sum_const' _ _
    _ ≤ 𝔠 * 𝔠 := by rw [mk_lvl]; exact mul_le_mul_left mu_le_continuum _
    _ = 𝔠 := continuum_mul_self

theorem mk_node : #Node = 𝔠 := by
  refine le_antisymm ?_ ?_
  · calc #Node ≤ #(ℝ × Σ w : Lvl, (Iio w → Bool)) := mk_le_of_injective trunc_injective
      _ = 𝔠 * #(Σ w : Lvl, (Iio w → Bool)) := by rw [mk_prod, mk_real, lift_id, lift_id]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul_right mk_sigma_le _
      _ = 𝔠 := continuum_mul_self
  · have : Nonempty Lvl := mk_ne_zero_iff.1 (by
      rw [mk_lvl]; exact (aleph0_pos.trans_le aleph0_le_mu).ne')
    let w₀ : Lvl := Classical.arbitrary Lvl
    rw [← mk_real]
    refine mk_le_of_injective (f := fun r : ℝ => (⟨r, w₀, fun _ => false, fun _ _ => rfl⟩ : Node))
      fun r r' h => ?_
    simpa using congrArg Node.lab h

/-- The nodes of the tree labelled `0` lying on the branch `b`. -/
def branch (b : Lvl → Bool) : Set Node := {x | x.lab = 0 ∧ ∀ v < x.len, x.code v = b v}

theorem isLowerSet_branch (b : Lvl → Bool) : IsLowerSet (branch b) := by
  rintro x y ⟨hl, hlen, hc⟩ ⟨hx0, hx⟩
  exact ⟨hl.trans hx0, fun v hv => (hc v hv).trans (hx v (lt_of_lt_of_le hv hlen))⟩

theorem isPWO_branch (b : Lvl → Bool) : (branch b).IsPWO := by
  rw [Set.IsPWO, partiallyWellOrderedOn_iff_exists_lt]
  intro f hf
  obtain ⟨m, n, hmn, hle⟩ := wellQuasiOrdered_le (fun n => (f n).len)
  exact ⟨m, n, hmn, ⟨(hf m).1.trans (hf n).1.symm, hle, fun v hv =>
    ((hf m).2 v hv).trans ((hf n).2 v (lt_of_lt_of_le hv hle)).symm⟩⟩

theorem isOpen_compl_branch (b : Lvl → Bool) : IsOpen (branch b)ᶜ :=
  Or.inr ⟨(isLowerSet_branch b).compl, by rw [compl_compl]; exact isPWO_branch b⟩

theorem compl_branch_injective : Function.Injective fun b : Lvl → Bool => (branch b)ᶜ := by
  have := Cardinal.noMaxOrder aleph0_le_mu
  intro b b' h
  simp only [compl_inj_iff] at h
  funext v
  obtain ⟨u, hu⟩ := exists_gt v
  let x : Node := ⟨0, u, fun t => if t < u then b t else false, fun t ht => by simp [not_lt.2 ht]⟩
  have hx : x ∈ branch b := ⟨rfl, fun t ht => by simp [x, ht]⟩
  rw [h] at hx
  have := hx.2 v hu
  simpa [x, hu] using this

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum Node := by
  rintro ⟨B, hB, hcard⟩
  have key : ∀ b : Lvl → Bool, ∃ t : Finset B, (branch b)ᶜ = ⋃ s ∈ t, (s : Set Node) := by
    intro b
    have ho := isOpen_compl_branch b
    obtain ⟨t, ht⟩ := (NoetherianSpace.isCompact (branch b)ᶜ).elim_finite_subcover
      (fun s : {s // s ∈ B ∧ s ⊆ (branch b)ᶜ} => s.val) (fun s => hB.isOpen s.property.1)
      (fun x hx => by
        obtain ⟨v, hvB, hxv, hvu⟩ := hB.exists_subset_of_mem_open hx ho
        exact mem_iUnion.2 ⟨⟨v, hvB, hvu⟩, hxv⟩)
    classical
    refine ⟨t.image fun s => ⟨s.val, s.property.1⟩, subset_antisymm ?_ ?_⟩
    · intro x hx
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 (ht hx)
      exact mem_iUnion₂.2 ⟨_, Finset.mem_image_of_mem _ hs, hxs⟩
    · refine iUnion₂_subset fun i hi => ?_
      obtain ⟨s, -, rfl⟩ := Finset.mem_image.1 hi
      exact s.property.2
  choose T hT using key
  have hinj : Function.Injective T := fun b b' h =>
    compl_branch_injective (show (branch b)ᶜ = (branch b')ᶜ by rw [hT b, hT b', h])
  have h1 : (2 : Cardinal) ^ mu ≤ #(Finset B) := by
    rw [← mk_lvl, ← mk_bool, power_def]
    exact mk_le_of_injective hinj
  have h2 : #(Finset B) ≤ 𝔠 := by
    classical
    calc #(Finset B) ≤ #(List B) := mk_le_of_surjective (f := List.toFinset)
            fun s => ⟨s.toList, Finset.toList_toFinset s⟩
      _ ≤ max ℵ₀ #B := mk_list_le_max _
      _ ≤ 𝔠 := max_le aleph0_le_continuum hcard
  exact absurd (continuum_lt_two_power_mu.trans_le (h1.trans h2)) (lt_irrefl _)

end TopologyByExample.PwoUpperSetTree
