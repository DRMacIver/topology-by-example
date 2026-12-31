/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Filters

/-!
# Compact witnesses in ordinal images

If a cluster point of the tails of an ordinal selection lies in the
same set as the selected points, finite dimension allows us to make
one further simultaneous limit. Otherwise a bounded interval provides
a compact countable witness to a failure of closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

open Cardinal hiding univ

universe u

variable {K X : Type u} [TopologicalSpace K] [TopologicalSpace X] {A : Set X}

private theorem FromBelow.truncate {I : Type} [LinearOrder I] {u : I → X}
    (h : FromBelow u) (t : I) : FromBelow fun j ↦ u (max j t) := by
  intro i V ho hm
  change u (max i t) ∈ V at hm
  rcases le_or_gt i t with hi | hi
  · refine ⟨∅, empty_subset _, finite_empty, fun j hj _ ↦ ?_⟩
    change u (max j t) ∈ V
    rw [max_eq_right (hj.le.trans hi)]
    exact max_eq_right hi ▸ hm
  rw [max_eq_left hi.le] at hm
  obtain ⟨B, hb, hf, hh⟩ := h i V ho hm
  refine ⟨insert t B, insert_subset hi hb, hf.insert t, fun j hj hprev ↦ ?_⟩
  change u (max j t) ∈ V
  rw [max_eq_left (hprev t (mem_insert _ _)).le]
  exact hh j hj fun k hk ↦ hprev _ (mem_insert_of_mem _ hk)

theorem FromBelow.compact_sample [CountablyTightSpace X] {E : Set OmegaOne}
    (he : IsCofinal E) {u : E → X} (h : FromBelow u) {x : X} (hx : x ∈ closure (range u)) :
    ∃ C ⊆ range u, IsCompact C ∧ C.Countable ∧ x ∈ closure C := by
  obtain ⟨S, hs, hc, hm⟩ := CountablyTightSpace.out _ _ hx
  choose f hf using fun y : S ↦ hs y.property
  have := hc.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun y ↦ (f y).val)
  obtain ⟨i, hi, hbi⟩ := he b
  let j : E := ⟨i, hi⟩
  have hsub : S ⊆ u '' Iic j :=
    fun y hy ↦ ⟨f ⟨y, hy⟩, (hb (mem_range_self _)).trans hbi, hf ⟨y, hy⟩⟩
  have hcnt : (Iic j).Countable :=
    (OmegaOne.countable_Iic i).preimage Subtype.val_injective
  exact ⟨_, image_subset_range _ _, h.isCompact_image j, hcnt.image u, closure_mono hsub hm⟩

namespace Simultaneous

/-- A countable compact witness avoiding all the earlier point closures. -/
def Witness (A P : Set X) : Prop :=
  ∃ C ⊆ A, IsCompact C ∧ C.Countable ∧ ¬closure C ⊆ A ∧ ∀ y ∈ C, ∀ p ∈ P, y ∉ closure {p}

variable {g : K → X} {F : Filter X} {z : K} {D : Set K} {P : Set X}

private theorem avoids [R0Space X] {E : Set OmegaOne} (he : IsCofinal E) {u : E → X}
    (hu : ∀ i, ∀ j > i, u j ∉ closure {u i}) (hp : P.Countable) :
    ∃ t : E, ∀ j ≥ t, ∀ p ∈ P, u j ∉ closure {p} := by
  classical
  have := he.nonempty.to_subtype
  have hit (p : P) : ∃ i : E, (∃ j, u j ∈ closure {p.val}) → u i ∈ closure {p.val} := by
    by_cases h : ∃ j, u j ∈ closure {p.val}
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨Classical.arbitrary E, fun he ↦ (h he).elim⟩
  choose i hi using hit
  have := hp.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun p ↦ (i p).val)
  obtain ⟨c, hbc⟩ := exists_gt b
  obtain ⟨a, ha, hca⟩ := he c
  refine ⟨⟨a, ha⟩, fun j hj p hp hm ↦ ?_⟩
  let q : P := ⟨p, hp⟩
  have hlt : i q < j := (lt_of_le_of_lt (hb (mem_range_self q)) hbc).trans_le (hca.trans hj)
  exact disjoint_left.mp (disjoint_of_not_mem (hu (i q) j hlt)) (hi q ⟨j, hm⟩ |> fun h ↦
    (specializes_iff_mem_closure.mpr h).symm.mem_closure) <|
      (specializes_iff_mem_closure.mpr hm).symm.mem_closure

theorem extract [CompactSpace K] [T2Space K] [R0Space X] [CountablyTightSpace X]
    (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (hg : Continuous g) (ha : IsSeqClosed A) (hP : P.Countable)
    (hdc : IsClosed D) (hdh : ∀ y ∈ D, ClusterPt (g y) F)
    (hz : z ∈ closure (D ∩ g ⁻¹' A)) (hza : g z ∉ A)
    (hn : ¬Witness A P) :
    ∃ y ∈ D ∩ g ⁻¹' A, z ∈ closure
      ((D ∩ g ⁻¹' A) ∩ {b | ClusterPt (g b) (F ⊓ 𝓝 (g y))}) := by
  classical
  by_contra! h
  let H := D ∩ g ⁻¹' A
  let J (y : K) := H ∩ {b | ClusterPt (g b) (F ⊓ 𝓝 (g y))}
  have step (y : K) : ∃ V ∈ 𝓝 z, IsClosed V ∧ (y ∈ H → Disjoint V (J y)) ∧
      (y ∈ H → ∀ b ∈ V, g b ∉ closure {g y}) := by
    by_cases hy : y ∈ H
    · have hm : z ∈ g ⁻¹' (closure ({g y} : Set X))ᶜ := by
        intro h
        exact hza (ha (x := fun _ ↦ g y) (fun _ ↦ hy.2)
          (tendsto_const_nhds.mono_right (specializes_iff_mem_closure.mpr h)))
      obtain ⟨V, hv, hv', hs⟩ := exists_mem_nhds_isClosed_subset
        (inter_mem ((isClosed_closure (s := J y)).isOpen_compl.mem_nhds (h y hy))
          ((isClosed_closure.isOpen_compl.preimage hg).mem_nhds hm))
      exact ⟨V, hv, hv', fun _ ↦ disjoint_left.mpr fun _ h₁ h₂ ↦
        (hs h₁).1 (subset_closure h₂), fun _ _ h ↦ (hs h).2⟩
    exact ⟨univ, univ_mem, isClosed_univ, fun h ↦ (hy h).elim, fun h ↦ (hy h).elim⟩
  choose V hv hvc hj hsep using step
  have hw (t : Finset K) : ∃ b ∈ H, ∀ y ∈ t, y ∈ H → b ∈ V y := by
    obtain ⟨b, hb, hm⟩ := mem_closure_iff_nhds.mp hz (⋂ i ∈ t, V i)
      ((biInter_mem t.finite_toSet).mpr fun i _ ↦ hv i)
    exact ⟨b, hm, fun y hy _ ↦ mem_iInter₂.mp hb y hy⟩
  have ht : Within H (fun y b ↦ Inseparable (g y) (g b)) := by
    intro L hL
    have hL' : Family (g ⁻¹' A) L :=
      { hL with sub := fun B hb ↦ (hL.sub B hb).trans inter_subset_right }
    obtain ⟨y, hy, hh⟩ := selector hd hp hc hg ha hL'
    obtain ⟨B, hb⟩ := hL.nonempty
    exact ⟨y, ⟨closure_minimal ((hL.sub _ hb).trans inter_subset_left) hdc
      (mem_iInter₂.mp hh.1 B hb), hy⟩, hh⟩
  obtain ⟨E, he, u, hu, hbelow, htail⟩ := ordinal_selection hp hg ht V (fun _ _ ↦ hvc _) hsep hw
  have := he.nonempty.to_subtype
  have := he.noMaxOrder
  obtain ⟨b, _, hb⟩ := isCompact_univ.exists_mapClusterPt
    (u := u) (f := atTop) (le_principal_iff.mpr univ_mem)
  obtain ⟨t, ht⟩ := avoids he (u := g ∘ u)
    (fun i j hij ↦ hsep _ (hu i) _ (htail i j hij)) hP
  let v (j) := g (u (max j t))
  have hbr : g b ∈ closure (range v) := by
    refine ((isClosed_closure (s := range v)).preimage hg).mem_of_mapClusterPt hb ?_
    filter_upwards [eventually_ge_atTop t] with i hi
    exact subset_closure ⟨i, by simp [v, hi]⟩
  obtain ⟨C, hs, hck, hcnt, hbc⟩ := (hbelow.truncate t).compact_sample he hbr
  have hca : C ⊆ A := by
    intro x hx
    obtain ⟨i, rfl⟩ := hs hx
    exact (hu _).2
  have hba : g b ∈ A := by
    by_contra hnot
    refine hn ⟨C, hca, hck, hcnt, fun h ↦ hnot (h hbc), fun x hx ↦ ?_⟩
    obtain ⟨i, rfl⟩ := hs hx
    exact ht _ (le_max_right i t)
  have hcf (x) (hx : x ∈ C) : ClusterPt x F := by
    obtain ⟨i, rfl⟩ := hs hx
    exact hdh _ (hu _).1
  obtain ⟨x, hx, hcl⟩ := compact_step hbc hck hcf
  obtain ⟨i, rfl⟩ := hs hx
  have hbD := hdc.mem_of_mapClusterPt hb (Eventually.of_forall fun i ↦ (hu i).1)
  have hmem := (hvc _).mem_of_mapClusterPt hb
    ((eventually_gt_atTop (max i t)).mono (htail _))
  exact disjoint_left.mp (hj _ (hu _)) hmem ⟨⟨hbD, hba⟩, hcl⟩

end Simultaneous

end TopologyByExample.OrdinalCopies
