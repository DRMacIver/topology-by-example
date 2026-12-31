/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCrossedSquare
import all TopologyByExample.Theorems.AlphaProductsMatrices
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# The diagonal of the two incompatible matrices

The subspace of corresponding pairs retains both obstructions in the
product. It has only one nonisolated point. Every other point is isolated
even in the ambient product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Crossed

open TopologyByExample.Alpha.Matrix

variable (p : Pair)

/-- The pairs with common cell index, including the pair of corners. -/
def paired : Set (Side p false × Side p true) :=
  {w | (show D from w.1) = w.2}

/-- The pair of cells at an index. -/
def matchCell (z : D) : paired p := ⟨(z, z), rfl⟩

theorem match_fst (z : paired p) : matchCell p z.val.1 = z :=
  Subtype.ext (Prod.ext rfl z.property)

theorem match_snd (z : paired p) : matchCell p z.val.2 = z :=
  Subtype.ext (Prod.ext (Eq.symm z.property) rfl)

theorem fst_corner (z : paired p) :
    z.val.1 = cell p false 0 0 ↔ z = matchCell p (0, 0) :=
  ⟨fun h ↦ (match_fst p z).symm.trans (congrArg (matchCell p) h),
    fun h ↦ congrArg (fun w : paired p ↦ w.val.1) h⟩

theorem snd_corner (z : paired p) :
    z.val.2 = cell p true 0 0 ↔ z = matchCell p (0, 0) :=
  ⟨fun h ↦ (match_snd p z).symm.trans (congrArg (matchCell p) h),
    fun h ↦ congrArg (fun w : paired p ↦ w.val.2) h⟩

theorem single_side (i : Bool) (x : Side p i) (h : x ≠ cell p i 0 0) :
    IsOpen {x} := fun he ↦ (h (Eq.symm he)).elim

/-- In any unmatched pair at least one coordinate is isolated. -/
theorem paired_closed : IsClosed (paired p) := by
  have := t1 p false
  have := t1 p true
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  rintro ⟨a, b⟩ (hne : (show D from a) ≠ b)
  by_cases ha : a = cell p false 0 0
  · have hb : b ≠ cell p true 0 0 := fun h ↦ hne (ha.trans h.symm)
    have hm : ({b}ᶜ : Set (Side p false)) ∈ 𝓝 a := isClosed_singleton.isOpen_compl.mem_nhds hne
    refine mem_of_superset (prod_mem_nhds hm ((single_side p true b hb).mem_nhds rfl)) ?_
    rintro ⟨x, y⟩ ⟨hx, hy⟩ h
    exact hx (Eq.trans h hy)
  have hm : ({a}ᶜ : Set (Side p true)) ∈ 𝓝 b :=
    isClosed_singleton.isOpen_compl.mem_nhds hne.symm
  refine mem_of_superset (prod_mem_nhds ((single_side p false a ha).mem_nhds rfl) hm) ?_
  rintro ⟨x, y⟩ ⟨hx, hy⟩ h
  exact hy (Eq.trans (Eq.symm h) hx)

/-- Every pair except the pair of corners is isolated. -/
theorem paired_isolated (z : paired p) (hz : z ≠ matchCell p (0, 0)) : IsOpen {z} := by
  have ho := single_side p false z.val.1 (mt (fst_corner p z).mp hz)
  have he : ({z} : Set (paired p)) = (fun w : paired p ↦ w.val.1) ⁻¹' {z.val.1} := by
    ext w
    exact ⟨fun h ↦ congrArg (fun w : paired p ↦ w.val.1) h, fun h ↦
      (match_fst p w).symm.trans ((congrArg (matchCell p) h).trans (match_fst p z))⟩
  rw [he]
  exact ho.preimage continuous_subtypeVal.fst

/-- A set converging to the pair of corners passes the tests on both sides. -/
theorem paired_finite {u : ℕ → D} (hr : RowFinite (range u))
    (ht : Tendsto (matchCell p ∘ u) atTop (𝓝 (matchCell p (0, 0)))) :
    (range u).Finite := by
  have ht' := (continuous_subtypeVal.tendsto _).comp ht
  exact p.separate _ hr
    ((converges_iff _ _).mp (WeakLimits.range_converges (X := Side p false) ht'.fst_nhds))
    ((converges_iff _ _).mp (WeakLimits.range_converges (X := Side p true) ht'.snd_nhds))

/-- The paired diagonal fails the fourth α-property. -/
theorem paired_not_four : ¬Space .four (paired p) := by
  intro h
  let f (n k : ℕ) := matchCell p (n, k)
  have ht (n : ℕ) : Tendsto (f n) atTop (𝓝 (matchCell p (0, 0))) :=
    IsInducing.subtypeVal.tendsto_nhds_iff.mpr
      ((tendsto_row p false n).prodMk_nhds (tendsto_row p true n))
  obtain ⟨r, c, hr, hd⟩ := sequence_diagonal ht
  let d (n : ℕ) : D := (r n, c n)
  have hi : Injective d := fun _ _ e ↦ hr.injective (Prod.mk.inj e).1
  apply infinite_range_of_injective hi
  refine paired_finite p ?_ hd
  intro i
  apply ((finite_Iic i).image d).subset
  rintro _ ⟨hk, n, rfl⟩
  exact ⟨n, (hr.id_le n).trans_eq (show r n = i from hk), rfl⟩

/-- The fourth condition witnesses nonsequentiality on the diagonal itself. -/
theorem paired_not_sequential : ¬SequentialSpace (paired p) := by
  intro h
  have := t1 p false
  have := t1 p true
  obtain ⟨E, hr, ho, hw⟩ := p.witness
  let o := matchCell p (0, 0)
  have hc : o ∈ closure (matchCell p '' E) := by
    refine mem_closure_iff_nhds.mpr fun W hW ↦ ?_
    rw [nhds_subtype_eq_comap] at hW
    obtain ⟨T, ht, hTW⟩ := mem_comap.mp hW
    obtain ⟨U, hu, V, hv, hUV⟩ := mem_nhds_prod_iff.mp ht
    obtain ⟨z, hz, hu', hv'⟩ := hw U V
      (fun A ha ↦ (show Converges (cell p false 0 0) A from
        (converges_iff _ _).mpr ha) _ hu)
      (fun A ha ↦ (show Converges (cell p true 0 0) A from
        (converges_iff _ _).mpr ha) _ hv)
    exact ⟨matchCell p z, hTW (hUV ⟨hu', hv'⟩), mem_image_of_mem _ hz⟩
  have hs : IsSeqClosed (matchCell p '' E) := by
    intro u y hu ht
    by_cases hy : y = o
    · subst y
      choose z hz he using hu
      have ht' : Tendsto (matchCell p ∘ z) atTop (𝓝 o) :=
        (show matchCell p ∘ z = u from funext he).symm ▸ ht
      have hf := paired_finite p
        (fun i ↦ (hr i).subset (inter_subset_inter Subset.rfl (range_subset_iff.mpr hz))) ht'
      exact image_mono (range_subset_iff.mpr hz) ((hf.image _).isClosed.mem_of_tendsto ht'
        (Eventually.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n)))
    obtain ⟨n, hn⟩ := (ht.eventually (eventually_mem_set.mpr
      ((paired_isolated p y hy).mem_nhds rfl))).exists
    exact (mem_singleton_iff.mp hn) ▸ hu n
  obtain ⟨z, hz, he⟩ := hs.isClosed.closure_subset hc
  exact ho ((show z = (0, 0) from congrArg (fun w : paired p ↦ w.val.1) he) ▸ hz)

end TopologyByExample.Alpha.Crossed
