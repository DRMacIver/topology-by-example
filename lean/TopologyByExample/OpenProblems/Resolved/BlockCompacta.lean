/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.OpenProblems.Resolved.BlockCosets
import TopologyByExample.OpenProblems.Resolved.FamilyEberlein
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# A tree of blocks is a first countable Eberlein compact space

A point of the tree of blocks `Y` is in at most one iterated block of each depth. So `Y` embeds in
a space `c₀(Γ)`. The points of the slice over `0` have countable bases of neighbourhoods, since the
group `G` is countable, and each point is the image of such a point under a homeomorphism.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BlockTree

namespace Dat

variable {P G : Type} [MetricSpace P] [Group G] {D : Dat P G}

/-- The tree of blocks is first countable. -/
theorem firstCountableTopology [CompactSpace P] [Countable G] : FirstCountableTopology D.Tree := by
  have h1 (p : P) : (𝓝 (D.base (zero, p))).IsCountablyGenerated := by
    obtain ⟨e, he⟩ := exists_isStd (D := D) one_pos
    choose O hO hO1 hO2 using fun q : Finset (ℕ ⊕ (G × ℕ)) × ℕ ↦
      he.exists_nhds p q.1.finite_toSet (Metric.ball_mem_nhds p (Nat.one_div_pos_of_nat (n := q.2)))
    have hb : (𝓝 (D.base (zero, p))).HasBasis (fun _ : Finset (ℕ ⊕ (G × ℕ)) × ℕ ↦ True) O := by
      refine ⟨fun N ↦ ⟨fun hN ↦ ?_, fun ⟨q, _, hq⟩ ↦ mem_of_superset (hO q) hq⟩⟩
      obtain ⟨J, hJ, V, hV, h1, h2⟩ := he.lim p N hN
      obtain ⟨δ, hδ, hδV⟩ := Metric.mem_nhds_iff.1 hV
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
      have hn' : Metric.ball p (1 / ((n : ℝ) + 1)) ⊆ V :=
        (Metric.ball_subset_ball hn.le).trans hδV
      refine ⟨(hJ.toFinset, n), trivial, fun y hy ↦ ?_⟩
      rcases he.cover y with ⟨p', rfl⟩ | ⟨i, z, rfl⟩
      · exact h2 p' (hn' (hO2 _ p' hy))
      · obtain ⟨h3, h4⟩ := hO1 _ i z hy
        exact h1 i (fun h ↦ h3 (by simpa using h)) z (hn' h4)
    exact hb.isCountablyGenerated
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨H, ⟨p, hp⟩, -⟩ := exists_homeo_near y one_pos
  have := h1 p
  rw [← hp, ← H.map_nhds_eq]
  infer_instance

private theorem at_eq_of_length (y : D.Tree) (w w' : List (Adr G)) (hl : w.length = w'.length)
    {x x' : Seq × P} (h : at' y w = .inl x) (h' : at' y w' = .inl x') : w = w' := by
  induction w generalizing w' y with
  | nil => exact (List.length_eq_zero_iff.1 hl.symm).symm
  | cons a w ih =>
    cases w' with
    | nil => cases hl
    | cons b w' =>
      rcases base_or_blk y with ⟨x, rfl⟩ | ⟨c, z, rfl⟩
      · exact absurd ((at_base_cons x a w).symm.trans h) (by simp)
      · have hb {d : Adr G} {v : List (Adr G)} {u : Seq × P}
            (h : at' (blk c z) (d :: v) = .inl u) : d = c := by
          by_contra hne
          exact absurd ((at_blk_ne hne z v).symm.trans h) (by simp)
        obtain rfl := hb h
        obtain rfl := hb h'
        rw [at_blk_self] at h h'
        rw [ih z w' (Nat.succ_injective hl) h h']

/-- A countable family of functions which separates the points of `S × P`. -/
private noncomputable def probe (d : ℕ → P) : Option (ℕ ⊕ ℕ) → Seq × P → ℝ
  | none, _ => 1
  | some (.inl i), x => (x.1 i).toNat
  | some (.inr i), x => min 1 (dist x.2 (d i))

private theorem continuous_probe (d : ℕ → P) (j) : Continuous (probe d j) := by
  rcases j with _ | i | i
  · exact continuous_const
  · exact (continuous_of_discreteTopology (f := fun b : Bool ↦ (b.toNat : ℝ))).comp
      ((continuous_apply i).comp continuous_fst)
  · exact continuous_const.min (continuous_snd.dist continuous_const)

private theorem probe_mem (d : ℕ → P) (j) (x : Seq × P) : probe d j x ∈ Icc (0 : ℝ) 1 := by
  rcases j with _ | i | i
  · exact ⟨zero_le_one, le_rfl⟩
  · exact ⟨Nat.cast_nonneg _, Nat.cast_le_one.2 (Bool.toNat_le _)⟩
  · exact ⟨le_min zero_le_one dist_nonneg, min_le_left _ _⟩

private theorem probe_injective {d : ℕ → P} (hd : DenseRange d) {x x' : Seq × P}
    (h : ∀ j, probe d j x = probe d j x') : x = x' := by
  refine Prod.ext (funext fun i ↦ ?_) ?_
  · have h1 : ((x.1 i).toNat : ℝ) = (x'.1 i).toNat := h (some (.inl i))
    have h2 : (x.1 i).toNat = (x'.1 i).toNat := by exact_mod_cast h1
    revert h2
    cases x.1 i <;> cases x'.1 i <;> simp
  · by_contra hne
    have h0 : 0 < min 1 (dist x.2 x'.2) := lt_min one_pos (dist_pos.2 hne)
    obtain ⟨i, hi⟩ := hd.exists_dist_lt x.2 (half_pos h0)
    have h1 : min 1 (dist x.2 (d i)) = min 1 (dist x'.2 (d i)) := h (some (.inr i))
    have h2 := min_le_left 1 (dist x.2 x'.2)
    have h3 := min_le_right 1 (dist x.2 x'.2)
    rw [min_eq_right (by linarith)] at h1
    have h4 : dist x'.2 (d i) < min 1 (dist x.2 x'.2) / 2 := by
      rcases min_choice 1 (dist x'.2 (d i)) with h5 | h5
      · rw [h5] at h1
        linarith
      · rw [h5] at h1
        linarith
    have h5 := dist_triangle_right x.2 x'.2 (d i)
    linarith

/-- The functions which embed the tree of blocks. -/
private noncomputable def coord (d : ℕ → P) (γ : List (Adr G) × Option (ℕ ⊕ ℕ)) (y : D.Tree) : ℝ :=
  Sum.elim (probe d γ.2) (fun _ ↦ 0) (at' y γ.1)

private theorem continuous_coord (d : ℕ → P) (γ : List (Adr G) × Option (ℕ ⊕ ℕ)) :
    Continuous (coord d γ : D.Tree → ℝ) :=
  ((continuous_probe d γ.2).sumElim continuous_const).comp (continuous_at' γ.1)

private theorem coord_mem (d : ℕ → P) (γ : List (Adr G) × Option (ℕ ⊕ ℕ)) (y : D.Tree) :
    coord d γ y ∈ Icc (0 : ℝ) 1 := by
  unfold coord
  rcases at' y γ.1 with x | u
  · exact probe_mem _ _ _
  · exact ⟨le_rfl, zero_le_one⟩

private theorem coord_separates {d : ℕ → P} (hd : DenseRange d) {y y' : D.Tree}
    (h : ∀ γ, coord d γ y = coord d γ y') : y = y' := by
  refine tree_ext fun w ↦ ?_
  have h1 (j) : coord d (w, j) y = coord d (w, j) y' := h (w, j)
  simp only [coord] at h1
  rcases h2 : at' y w with x | u <;> rcases h3 : at' y' w with x' | u' <;>
    simp only [h2, h3, Sum.elim_inl, Sum.elim_inr] at h1
  · rw [probe_injective hd h1]
  · exact absurd (h1 none) one_ne_zero
  · exact absurd (h1 none).symm one_ne_zero
  · rfl

private theorem coord_finite (d : ℕ → P) (y : D.Tree) (n : ℕ) (j) :
    {γ : List (Adr G) × Option (ℕ ⊕ ℕ) |
      γ.1.length = n ∧ γ.2 = j ∧ coord d γ y ≠ 0}.Subsingleton := by
  rintro ⟨w, i⟩ ⟨h1, h2, h3⟩ ⟨w', i'⟩ ⟨h1', h2', h3'⟩
  simp only [coord] at h1 h2 h3 h1' h2' h3'
  rcases h4 : at' y w with x | u
  · rcases h5 : at' y w' with x' | u'
    · rw [at_eq_of_length y w w' (h1.trans h1'.symm) h4 h5, h2, h2']
    · rw [h5] at h3'
      exact absurd rfl h3'
  · rw [h4] at h3
    exact absurd rfl h3

/-- The tree of blocks is an Eberlein compact space. -/
theorem eberleinCompactSpace [CompactSpace P] [Nonempty P] : EberleinCompactSpace D.Tree := by
  have hd := TopologicalSpace.denseRange_denseSeq P
  refine Retractions.eberleinCompactSpace_of_family
    (f := fun γ : List (Adr G) × Option (ℕ ⊕ ℕ) ↦ coord (TopologicalSpace.denseSeq P) γ)
    (continuous_coord _) (fun γ y ↦ ?_) (fun y y' ↦ coord_separates hd) fun ε hε ↦
      ⟨fun γ ↦ Encodable.encode (γ.1.length, γ.2), fun y k ↦ ?_⟩
  · have := coord_mem (TopologicalSpace.denseSeq P) γ y
    rw [abs_of_nonneg this.1]
    exact this.2
  · refine Subsingleton.finite ?_
    intro γ hγ γ' hγ'
    have h1 := Encodable.encode_injective (hγ.1.trans hγ'.1.symm)
    simp only [Prod.mk.injEq] at h1
    refine coord_finite (TopologicalSpace.denseSeq P) y γ.1.length γ.2 ⟨rfl, rfl, ?_⟩
      ⟨h1.1.symm, h1.2.symm, ?_⟩ <;> rintro h2
    · have := hγ.2
      rw [h2, abs_zero] at this
      linarith
    · have := hγ'.2
      rw [h2, abs_zero] at this
      linarith

/-- The tree of blocks is a Valdivia compact space. -/
theorem isValdiviaCompact [CompactSpace P] [Nonempty P] : IsValdiviaCompact D.Tree := by
  have hd := TopologicalSpace.denseRange_denseSeq P
  let e : D.Tree → (List (Adr G) × Option (ℕ ⊕ ℕ) → Icc (0 : ℝ) 1) :=
    fun y γ ↦ ⟨coord (TopologicalSpace.denseSeq P) γ y, coord_mem _ γ y⟩
  have he : Continuous e := continuous_pi fun γ ↦ (continuous_coord _ γ).subtype_mk _
  have hi : Function.Injective e := fun y y' h ↦ coord_separates hd fun γ ↦
    congrArg Subtype.val (congrFun h γ)
  refine ⟨inferInstance, inferInstance, _, e, (he.isClosedEmbedding hi).isEmbedding, ?_⟩
  have : {y : D.Tree | {γ | (e y γ).val ≠ 0}.Countable} = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    refine (countable_iUnion fun q : ℕ × Option (ℕ ⊕ ℕ) ↦
      (coord_finite (TopologicalSpace.denseSeq P) y q.1 q.2).countable).mono fun γ hγ ↦ ?_
    exact mem_iUnion.2 ⟨(γ.1.length, γ.2), rfl, rfl, hγ⟩
  rw [this]
  exact dense_univ

end Dat

end TopologyByExample.OpenProblems.Resolved.BlockTree
