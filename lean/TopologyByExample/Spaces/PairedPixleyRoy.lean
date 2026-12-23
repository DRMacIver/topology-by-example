/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairedSpace
public import TopologyByExample.Spaces.PixleyRoyLine
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A paired Pixley–Roy space

Every nonempty open set of the Pixley–Roy space of the line has as many points as the line, and so
has the set of all pairs of basic open sets. So we can choose disjoint pairs of points, continuum
many for each two basic open sets, by a transfinite recursion. The space of these pairs is a
strongly connected, locally connected, metacompact Hausdorff space with the countable chain
condition. It is not separable, and no countable set is a dispersion set.

## Main statements

* `TopologyByExample.PairedPixleyRoy.exists_pairing`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace Cardinal

namespace TopologyByExample

namespace PairedPixleyRoy

open PixleyRoyLine

/-- A basic neighbourhood of a finite set. -/
noncomputable def near (p : Space × ℕ) : Set Space :=
  basic (points p.1) (Metric.thickening (1 / (p.2 + 1 : ℝ)) (points p.1))

theorem exists_near {U : Set Space} (hU : IsOpen U) (hne : U.Nonempty) : ∃ p, near p ⊆ U := by
  obtain ⟨F, hF⟩ := hne
  obtain ⟨n, hn⟩ := exists_thickening (hU.mem_nhds hF)
  exact ⟨(F, n), hn⟩

theorem continuum_le_near (p : Space × ℕ) : 𝔠 ≤ #(near p) := by
  classical
  let V := Metric.thickening (1 / (p.2 + 1 : ℝ)) (points p.1 : Set ℝ)
  obtain ⟨a, ha⟩ := p.1.property
  have hsub : (points p.1 : Set ℝ) ⊆ V := Metric.self_subset_thickening (by positivity) _
  have ho : IsOpen (V \ points p.1) := Metric.isOpen_thickening.sdiff
    (points p.1).finite_toSet.isClosed
  have hne : (V \ points p.1).Nonempty := by
    by_contra hn
    have h1 : V ⊆ points p.1 := sdiff_eq_empty.1 (not_nonempty_iff_eq_empty.1 hn)
    have h2 := continuum_le_cardinal_of_isOpen ℝ (Metric.isOpen_thickening : IsOpen V) ⟨a, hsub ha⟩
    exact absurd (h2.trans (lt_aleph0_iff_set_finite.2
      ((points p.1).finite_toSet.subset h1)).le) aleph0_lt_continuum.not_ge
  refine (continuum_le_cardinal_of_isOpen ℝ ho hne).trans (mk_le_of_injective
    (f := fun x ↦ (⟨mk (insert x.val (points p.1)) (Finset.insert_nonempty _ _),
      Finset.subset_insert _ _, ?_⟩ : near p)) fun x y hxy ↦ ?_)
  · intro y hy
    rcases Finset.mem_insert.1 (Finset.mem_coe.1 hy) with rfl | hy
    exacts [x.property.1, hsub hy]
  · have h : insert x.val (points p.1) = insert y.val (points p.1) :=
      congrArg (fun z : near p ↦ points z.val) hxy
    have hx := h ▸ Finset.mem_insert_self x.val (points p.1)
    exact Subtype.ext ((Finset.mem_insert.1 hx).resolve_right fun hx' ↦ x.property.2 hx')

/-- There is a pairing of the Pixley–Roy space of the line with uncountably many pairs between any
two nonempty open sets. -/
theorem exists_pairing : ∃ P : Pairing Space, ∀ D : Set Space, D.Countable → ∀ U V : Set Space,
    IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → ∃ z ∈ U, P.partner z ∈ V ∧ z ∉ D := by
  let I := ((Space × ℕ) × (Space × ℕ)) × ℝ
  have hI : #(I × Bool) = 𝔠 := by simp [I, mk_space, Cardinal.mk_real]
  obtain ⟨f, hf, hfS⟩ := exists_injective_choice
    (fun i : I × Bool ↦ near (if i.2 then i.1.1.1 else i.1.1.2))
    fun i ↦ hI.trans_le (continuum_le_near _)
  obtain ⟨σ, hσ, -, hσσ⟩ := exists_involution hf
  have hrich : ∀ D : Set Space, D.Countable → ∀ U V : Set Space, IsOpen U → IsOpen V →
      U.Nonempty → V.Nonempty → ∃ z ∈ U, σ z ∈ V ∧ z ∉ D := fun D hD U V hU hV hUn hVn ↦ by
    obtain ⟨p, hp⟩ := exists_near hU hUn
    obtain ⟨q, hq⟩ := exists_near hV hVn
    have hinj : Function.Injective fun x : ℝ ↦ f (((p, q), x), true) := fun x y h ↦ by
      exact congrArg (fun i : I × Bool ↦ i.1.2) (hf h)
    obtain ⟨x, hx⟩ : ∃ x : ℝ, f (((p, q), x), true) ∉ D := by
      by_contra! hn
      exact not_countable_univ (α := ℝ) ((hD.preimage hinj).mono fun x _ ↦ hn x)
    exact ⟨_, hp (hfS (((p, q), x), true)), by
      rw [hσ]; exact hq (hfS (((p, q), x), false)), hx⟩
  refine ⟨⟨σ, hσσ, fun U V hU hV hUn hVn ↦ ?_⟩, hrich⟩
  obtain ⟨z, h1, h2, -⟩ := hrich ∅ countable_empty U V hU hV hUn hVn
  exact ⟨z, h1, h2⟩

/-- A pairing with uncountably many pairs between any two nonempty open sets. -/
noncomputable def pairing : Pairing PixleyRoyLine.Space := exists_pairing.choose

/-- The space of pairs of the Pixley–Roy space of the line. -/
abbrev Pairs := Paired pairing

instance : Uncountable PixleyRoyLine.Space := by
  rw [← aleph0_lt_mk_iff, mk_space]
  exact aleph0_lt_continuum

/-- The sets that contain a given finite set. -/
theorem isOpen_above (F : Space) : IsOpen (basic (points F) univ) ∧ F ∈ basic (points F) univ :=
  ⟨isOpen_basic _ isOpen_univ, mem_basic_self (subset_univ _)⟩

theorem finite_above (G : Space) : {F : Space | G ∈ basic (points F) univ}.Finite :=
  Finite.of_finite_image ((points G).powerset.finite_toSet.subset (by
    rintro _ ⟨F, hF, rfl⟩
    exact Finset.mem_coe.2 (Finset.mem_powerset.2 hF.1))) points_injective.injOn

instance metacompactSpace : MetacompactSpace Pairs :=
  Paired.metacompactSpace isOpen_above finite_above

instance totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Pairs :=
  Paired.totallyPathDisconnectedSpace isOpen_above finite_above

theorem not_separableSpace : ¬SeparableSpace Pairs :=
  Paired.not_separableSpace isOpen_above finite_above

theorem ccc (S : Set (Set Pairs)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable :=
  Paired.ccc (fun S hS hd ↦ countable_of_pairwiseDisjoint S hS hd) S hS hd

theorem isMeagre_univ : IsMeagre (univ : Set Pairs) :=
  Paired.isMeagre_univ PixleyRoyLine.isMeagre_univ

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Pairs :=
  Paired.not_hasCountableDispersionSet exists_pairing.choose_spec

theorem not_lindelofSpace : ¬LindelofSpace Pairs := by
  refine Paired.not_lindelofSpace (T := range fun x : ℝ ↦ mk {x} (Finset.singleton_nonempty x))
    (fun h ↦ ?_) fun F ↦ ⟨_, (isOpen_above F).1, (isOpen_above F).2, ?_⟩
  · refine not_countable_univ (α := ℝ) (countable_of_injective_of_countable_image
      (f := fun x : ℝ ↦ mk {x} (Finset.singleton_nonempty x)) (fun x _ y _ hxy ↦ ?_)
      (image_univ ▸ h))
    exact Finset.singleton_injective (congrArg points hxy)
  · rintro _ ⟨h, x, rfl⟩ _ ⟨h', y, rfl⟩
    obtain ⟨a, ha⟩ := F.property
    have hx : a = x := Finset.mem_singleton.1 (h.1 ha)
    have hy : a = y := Finset.mem_singleton.1 (h'.1 ha)
    rw [← hx, ← hy]

instance : Nonempty Pairs := ⟨Paired.mk pairing (Classical.arbitrary _)⟩

theorem mk_pairs : #Pairs = 𝔠 := Paired.mk_eq_continuum mk_space

instance : Nontrivial Pairs := by
  rw [← one_lt_iff_nontrivial, mk_pairs]
  exact one_lt_aleph0.trans aleph0_lt_continuum

theorem not_t25Space : ¬T25Space Pairs := Paired.not_t25Space

end PairedPixleyRoy

end TopologyByExample
