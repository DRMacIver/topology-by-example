/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Prescribe
public import TopologyByExample.Theorems.CWFixedPoints.Local.IntervalIndex
import TopologyByExample.Theorems.CWFixedPoints.Local.Region

/-!
# Inserting one prescribed fixed set

An interval model can be installed by a homotopy supported in the working
region. Shrink this region by the closed coordinate ball on which the model
has been installed. The remaining fixed set in the region is compact and
the exterior contribution increases by the model's weight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.IntervalModel.Placement

open Lefschetz

variable {X : Type} [TopologicalSpace X] [T2Space X] {m : ℕ} {M : IntervalModel X}
  (P : M.Placement m) {W : Set X} {f g : C(X, X)}

private theorem compact_remainder (hs : P.outer ⊆ W)
    (hk : IsCompact {x | x ∈ W ∧ f x = x})
    (he : EqOn g f P.outerᶜ) (hg : EqOn g (M.via P.coord) P.core) :
    IsCompact {x | x ∈ W \ P.core ∧ g x = x} := by
  have heq : {x | x ∈ W \ P.core ∧ g x = x} =
      ({x | x ∈ W ∧ f x = x} ∪ P.outer) ∩ {x | g x = x} ∩ (P.chart '' ball 0 1)ᶜ := by
    ext x
    constructor
    · rintro ⟨⟨hx, hn⟩, hx'⟩
      refine ⟨⟨?_, hx'⟩, fun h ↦ hn (image_mono ball_subset_closedBall h)⟩
      by_cases h : x ∈ P.outer
      · exact Or.inr h
      exact Or.inl ⟨hx, (he h).symm.trans hx'⟩
    · rintro ⟨⟨hx, hx'⟩, hn⟩
      refine ⟨⟨hx.elim (fun h ↦ h.1) (fun h ↦ hs h), ?_⟩, hx'⟩
      exact fun h ↦ hn (P.inside (P.precise _ h ((hg h).symm.trans hx')))
  rw [heq]
  exact ((hk.union P.compact_outer).inter_right
    (isClosed_eq g.continuous continuous_id)).inter_right
    (P.embedding.isOpenMap _ isOpen_ball).isClosed_compl

variable [CompactSpace X] [CWComplexSpace X]

omit [T2Space X] in
private theorem index_core (hg : EqOn g (M.via P.coord) P.core) (J : Index X) :
    J.eval P.core g = M.weight := by
  have hz : J.eval (P.core \ M.locus) g = 0 := J.zero fun x hx h ↦
    hx.2 (P.precise _ hx.1 ((hg hx.1).symm.trans h))
  conv_lhs => rw [← union_sdiff_cancel P.locus_subset]
  rw [J.union _ disjoint_sdiff_right, hz, add_zero, (P.realized hg).index]

/-- Install one model, keeping the earlier exterior germs and recording
the enlarged exterior's index. -/
theorem install {e : (Fin m → ℝ) → X} (he : IsOpenEmbedding e) (ho : IsOpen W)
    (hs : P.outer ⊆ W) (hp : range M.path ⊆ range e)
    (hf : MapsTo f W (range e)) (hk : IsCompact {x | x ∈ W ∧ f x = x}) :
    ∃ g : C(X, X), MapsTo g W (range e) ∧ (∀ x ∉ W, g =ᶠ[𝓝 x] f) ∧
      M.Realized g ∧ (∀ x ∈ P.core, g x = x → x ∈ M.locus) ∧
      IsCompact {x | x ∈ W \ P.core ∧ g x = x} ∧ number g = number f ∧
      ∀ J : Index X, J.eval (W \ P.core)ᶜ g = J.eval Wᶜ f + (M.weight : ℚ) := by
  let U := P.chart '' ball 0 2
  have hu : IsOpen U := P.embedding.isOpenMap _ isOpen_ball
  have hsub : U ⊆ P.outer := image_mono ball_subset_closedBall
  have hk' : P.core ⊆ U := image_mono (closedBall_subset_ball one_lt_two)
  have hm : MapsTo (M.via P.coord) U (range e) :=
    fun _ _ ↦ hp (mem_range_self _)
  obtain ⟨g, hgm, hg, heg⟩ := prescribe_on_closed he P.compact_core.isClosed hu hk'
    (hf.mono_left (hsub.trans hs)) hm
  have hgf : ∀ x ∉ P.outer, g =ᶠ[𝓝 x] f :=
    fun x hx ↦ heg x (fun h ↦ hx (hsub h))
  have hew : ∀ x ∉ W, g =ᶠ[𝓝 x] f := fun x hx ↦ hgf x (fun h ↦ hx (hs h))
  have hgw : MapsTo g W (range e) := by
    intro x hx
    by_cases h : x ∈ U
    · exact hgm h
    exact (heg x h).self_of_nhds.symm ▸ hf hx
  obtain ⟨H, -⟩ := region_homotopy he ho hf hgw hew
  refine ⟨g, hgw, hew, P.realized hg, fun x hx h ↦ P.precise _ hx ((hg hx).symm.trans h),
    P.compact_remainder hs hk (fun x hx ↦ (hgf x hx).self_of_nhds) hg,
    (number_homotopic (f := f) (g := g) ⟨H⟩).symm, fun J ↦ ?_⟩
  have hex : J.eval Wᶜ g = J.eval Wᶜ f := J.congr fun x hx ↦ Or.inr (hew x hx)
  have hd : Disjoint Wᶜ P.core := disjoint_compl_left.mono_right (P.core_subset.trans hs)
  rw [compl_sdiff, union_comm, J.union _ hd, hex, P.index_core hg]

end TopologyByExample.FixedPointIndex.IntervalModel.Placement
