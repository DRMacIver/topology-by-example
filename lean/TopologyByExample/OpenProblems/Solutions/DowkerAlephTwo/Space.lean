/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DowkerAlephTwo.Combinatorics
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.OpenProblems.Definitions

/-!
# A Dowker space of cardinality `ℵ₂` in ZFC

Let `Y` be a big closed subset of the walk space on `ω₂ × ℤ` with no two disjoint big closed
subsets (`exists_core`). Then:

* `Y` is normal (`normalSpace_core`): of two disjoint closed subsets one is bounded, and a bounded
  closed set can be separated from any disjoint closed set (`separatedNhds_of_bounded`);
* `Y` is not countably metacompact (`not_countablyMetacompactSpace_core`): the closed sets
  `F n = {y | y.z < -n}` decrease to the empty set; open supersets with empty intersection would
  have closed complements covering `Y`, each disjoint from the big closed set `F n` and hence
  bounded, and countably many bounded sets cannot cover the big set `Y`;
* `Y` is `T₁`, and it has at most `ℵ₂` points.

So `Y` is a Dowker space of cardinality at most `ℵ₂` (`exists_dowkerSpace_card_le_aleph_two`).
The construction and the argument are Carvalho and Rodrigues's; only the Dowker property and the
cardinality bound of their Theorem D are formalized here. Not claimed as new.

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint, Theorem D, Lemma 6.10, Propositions 6.12 and 6.14 (read
  in full). Formalized following that preprint, with the following departures: normality is
  proved directly from the Lindelöf property of initial pieces instead of through the extension
  of maps into metrizable spaces (Lemma 6.11, Proposition 6.12); the failure of countable
  metacompactness uses decreasing closed sets (the library's
  `exists_open_supersets_of_countablyMetacompactSpace`) instead of Proposition 4.9; the P-space
  property, the character, collectionwise ultranormality and the non-normality of `Y²` are not
  formalized, and only `#Y ≤ ℵ₂` is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Cardinal

namespace TopologyByExample.DowkerAlephTwo

/-- The core: a big closed set with no two disjoint big closed subsets. -/
def core : Set Pt := exists_core.choose

theorem isClosed_core : IsClosed core := exists_core.choose_spec.1

theorem big_core : Big core := exists_core.choose_spec.2.1

theorem core_spec {H K : Set Pt} (hH : IsClosed H) (hK : IsClosed K) (hHY : H ⊆ core)
    (hKY : K ⊆ core) (hHK : Disjoint H K) (hHb : Big H) (hKb : Big K) : False :=
  exists_core.choose_spec.2.2 H K hH hK hHY hKY hHK hHb hKb

theorem isClosed_image_core {A : Set core} (hA : IsClosed A) :
    IsClosed (Subtype.val '' A) :=
  isClosed_core.isClosedMap_subtypeVal A hA

/-- **Normality** of the core. -/
theorem normalSpace_core : NormalSpace core := by
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  have hA' := isClosed_image_core hA
  have hB' := isClosed_image_core hB
  have hAB' : Disjoint (Subtype.val '' A) (Subtype.val '' B) :=
    (disjoint_image_iff Subtype.val_injective).mpr hAB
  have hsep : SeparatedNhds (Subtype.val '' A) (Subtype.val '' B) := by
    by_cases hbA : Big (Subtype.val '' A)
    · by_cases hbB : Big (Subtype.val '' B)
      · exact (core_spec hA' hB' (Subtype.coe_image_subset _ _) (Subtype.coe_image_subset _ _) hAB'
          hbA hbB).elim
      · obtain ⟨β, hβ⟩ := exists_subset_Le_of_not_big hbB
        exact (separatedNhds_of_bounded hB' hA' hAB'.symm hβ).symm
    · obtain ⟨β, hβ⟩ := exists_subset_Le_of_not_big hbA
      exact separatedNhds_of_bounded hA' hB' hAB' hβ
  have h := hsep.preimage (continuous_subtypeVal (p := (· ∈ core)))
  convert h using 1 <;> exact (preimage_image_eq _ Subtype.val_injective).symm

theorem isClosed_z_lt (c : ℤ) : IsClosed {p : Pt | p.z < c} := by
  have h := (isOpen_z_ge c).isClosed_compl
  convert h using 1
  ext p
  simp

/-- **The core is not countably metacompact** (Carvalho–Rodrigues, Proposition 6.14). -/
theorem not_countablyMetacompactSpace_core : ¬ CountablyMetacompactSpace core := by
  intro hcm
  let F : ℕ → Set core := fun n ↦ {y | y.val.z < -(n : ℤ)}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦
    (isClosed_z_lt (-(n : ℤ))).preimage continuous_subtypeVal
  have hFm : Antitone F := fun n m hnm y hy ↦ by
    change y.val.z < -(n : ℤ)
    have : y.val.z < -(m : ℤ) := hy
    have : (n : ℤ) ≤ m := by exact_mod_cast hnm
    omega
  have hF : ⋂ n, F n = ∅ := by
    ext y
    simp only [mem_iInter, mem_empty_iff_false, iff_false, not_forall]
    refine ⟨y.val.z.natAbs, ?_⟩
    change ¬ y.val.z < -(y.val.z.natAbs : ℤ)
    omega
  obtain ⟨G, hGo, hFG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hF
  have hbig : ∀ n, Big (Subtype.val '' F n) := fun n θ ↦ by
    obtain ⟨p, ⟨hpY, hpz⟩, hθp⟩ := big_inter_z_lt isClosed_core big_core (-(n : ℤ)) θ
    exact ⟨p, ⟨⟨p, hpY⟩, hpz, rfl⟩, hθp⟩
  have hbd : ∀ n, ∃ β, Subtype.val '' (G n)ᶜ ⊆ Le β := fun n ↦ by
    by_contra hcon
    have hb : Big (Subtype.val '' (G n)ᶜ) := by
      by_contra hnb
      exact hcon (exists_subset_Le_of_not_big hnb)
    refine core_spec (isClosed_image_core (hGo n).isClosed_compl)
      (isClosed_image_core (hFc n)) (Subtype.coe_image_subset _ _)
      (Subtype.coe_image_subset _ _) ?_ hb (hbig n)
    exact (disjoint_image_iff Subtype.val_injective).mpr
      (disjoint_compl_left.mono_right (hFG n))
  choose β hβ using hbd
  obtain ⟨b, hb⟩ := exists_gt_of_countable (countable_range β)
  obtain ⟨p, hpY, hbp⟩ := big_core b
  have hnot : (⟨p, hpY⟩ : core) ∉ ⋂ n, G n := by
    rw [hG]
    exact notMem_empty _
  simp only [mem_iInter, not_forall] at hnot
  obtain ⟨n, hn⟩ := hnot
  have hle := mem_Le.mp (hβ n ⟨⟨p, hpY⟩, hn, rfl⟩)
  exact absurd (lt_of_le_of_lt hle (hb _ ⟨n, rfl⟩)) (not_lt.mpr hbp.le)

theorem not_countablyParacompactSpace_core : ¬ CountablyParacompactSpace core := fun h ↦
  not_countablyMetacompactSpace_core
    (@countablyMetacompactSpace_of_countablyParacompactSpace _ _ h)

/-- The core is a Dowker space. -/
theorem isDowkerSpace_core : OpenProblems.IsDowkerSpace core :=
  ⟨normalSpace_core, inferInstance, not_countablyParacompactSpace_core⟩

/-- The points of `ω₂ × ℤ` are equivalent to pairs. -/
def ptEquiv : Pt ≃ Omega2 × ℤ where
  toFun p := (p.o, p.z)
  invFun q := ⟨q.1, q.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem mk_pt : #Pt = ℵ_ 2 := by
  rw [Cardinal.mk_congr ptEquiv, mk_prod, lift_id, lift_id, mk_omega2, mk_int]
  have h0 : ℵ₀ ≤ Order.succ (ℵ_ 1 : Cardinal.{0}) := (aleph0_le_aleph 1).trans (Order.le_succ _)
  rw [Cardinal.mul_eq_left h0 h0 aleph0_ne_zero, succ_aleph, one_add_one_eq_two]

theorem mk_core_le : #core ≤ ℵ_ 2 := (mk_set_le core).trans_eq mk_pt

/-- **A ZFC Dowker space of cardinality at most `ℵ₂`** (Carvalho–Rodrigues, Theorem D, preprint).
-/
theorem exists_dowkerSpace_card_le_aleph_two :
    ∃ (X : Type) (_ : TopologicalSpace X), OpenProblems.IsDowkerSpace X ∧ #X ≤ ℵ_ 2 :=
  ⟨core, inferInstance, isDowkerSpace_core, mk_core_le⟩

end TopologyByExample.DowkerAlephTwo
