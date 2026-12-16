/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactification.OnePoint.Sphere
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Irrational
public import TopologyByExample.Spaces.Polish.Bundle15
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.General.Bundle18
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.CompactHausdorff.Bundle03
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.GroupsAndActions.Bundle04
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.CWComplexes.Bundle01
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle20
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle06
public import TopologyByExample.Theorems.Polish.Bundle07
public import TopologyByExample.Theorems.Polish.Bundle14
public import TopologyByExample.Theorems.Polish.Bundle15
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.HomeomorphismGroups.Bundle05`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AbelianOrbitFinite
section _Consolidated_001

/-!
# Finite-orbit compact metrizable spaces with abelian torsion homeomorphism group

An infinite such space would contain an infinite clopen homogeneous subspace
whose own homeomorphism group is abelian, which is impossible by compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open AbelianOrbit TopologicalSpace

/-- A compact metrizable space with finitely many orbits and abelian torsion
homeomorphism group is finite. -/
theorem finite_of_compact_metrizable_abelian_torsion_finiteOrbits {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X] [AbelianHomeomorphismGroup X]
    [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] : Finite X := by
  by_contra h
  have : Infinite X := ⟨h⟩
  obtain ⟨x, hi, hc, hd⟩ := exists_clopen_hull (X := X)
  have : CompactSpace (hull x) := isCompact_iff_compactSpace.mp hc.isClosed.isCompact
  have := abelianHomeomorphismGroup_of_isClopen hc
  have := finite_orbits_hull x
  have := homogeneous_of_dense_orbits (dense_orbits_hull x hd)
  exact hi (Set.finite_coe_iff.mp (compact_t2_homogeneous_abelian_finite (X := hull x)))

end TopologyByExample.HomeoGroups

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.AnticompactHomeoGroups
section _Consolidated_002

/-!
# Homeomorphism groups of anticompact spaces

Two general facts about homeomorphism groups.

* `TopologyByExample.HomeoGroups.exists_homeomorph_swap`: if `U` and `W` are disjoint clopen
  sets and `f`, `g` are mutually inverse continuous maps between them, then the map equal to `f`
  on `U`, to `g` on `W` and to the identity elsewhere is a homeomorphism of the whole space.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_anticompact_accPt_orbit`: in a
  `T₁`, totally separated space in which every compact set is finite, if some point is an
  accumulation point of its own orbit under the homeomorphism group, then the homeomorphism
  group is not a topological group in the compact-open topology. Compact test sets are finite,
  and transporting by homeomorphisms shows that every neighbourhood of every orbit point meets
  the orbit in infinitely many points, so the orbit escapes every compact test set.

Short standard arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- The map equal to `f` on `U`, to `g` on `W`, and to the identity elsewhere. -/
noncomputable def swapPiecewise (U W : Set X) (f g : X → X) : X → X := by
  classical
  exact fun z ↦ if z ∈ U then f z else if z ∈ W then g z else z

/-- Mutually inverse continuous maps between two disjoint clopen sets extend, by the identity
elsewhere, to a homeomorphism of the whole space that agrees with `f` on `U`. -/
theorem exists_homeomorph_swap {U W : Set X} (hU : IsClopen U) (hW : IsClopen W)
    (hUW : Disjoint U W) {f g : X → X} (hf : ContinuousOn f U) (hg : ContinuousOn g W)
    (hfU : MapsTo f U W) (hgW : MapsTo g W U) (hgf : ∀ z ∈ U, g (f z) = z)
    (hfg : ∀ z ∈ W, f (g z) = z) : ∃ σ : X ≃ₜ X, ∀ z ∈ U, σ z = f z := by
  classical
  let s : X → X := swapPiecewise U W f g
  have hsU : ∀ z ∈ U, s z = f z := fun z hz ↦ by simp [s, swapPiecewise, hz]
  have hsW : ∀ z ∈ W, s z = g z := fun z hz ↦ by
    simp [s, swapPiecewise, hz, disjoint_right.mp hUW hz]
  have hsO : ∀ z, z ∉ U → z ∉ W → s z = z := fun z hzU hzW ↦ by
    simp [s, swapPiecewise, hzU, hzW]
  have hinv : ∀ z, s (s z) = z := by
    intro z
    by_cases hzU : z ∈ U
    · rw [hsU z hzU, hsW _ (hfU hzU), hgf z hzU]
    · by_cases hzW : z ∈ W
      · rw [hsW z hzW, hsU _ (hgW hzW), hfg z hzW]
      · rw [hsO z hzU hzW, hsO z hzU hzW]
  have hcont : Continuous s := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    by_cases hzU : z ∈ U
    · have hn : U ∈ 𝓝 z := hU.isOpen.mem_nhds hzU
      exact ((hf.continuousAt hn).congr
        (mem_of_superset hn fun w hw ↦ (hsU w hw).symm))
    · by_cases hzW : z ∈ W
      · have hn : W ∈ 𝓝 z := hW.isOpen.mem_nhds hzW
        exact ((hg.continuousAt hn).congr
          (mem_of_superset hn fun w hw ↦ (hsW w hw).symm))
      · have hn : (U ∪ W)ᶜ ∈ 𝓝 z :=
          (hU.isClosed.union hW.isClosed).isOpen_compl.mem_nhds (by simp [hzU, hzW])
        refine (continuous_id.continuousAt).congr (mem_of_superset hn fun w hw ↦ ?_)
        simp only [compl_union, mem_inter_iff, mem_compl_iff] at hw
        exact (hsO w hw.1 hw.2).symm
  let σ : X ≃ₜ X :=
    { toFun := s
      invFun := s
      left_inv := hinv
      right_inv := hinv
      continuous_toFun := hcont
      continuous_invFun := hcont }
  exact ⟨σ, hsU⟩

/-- In a `T₁`, totally separated, anticompact space, a point that is an accumulation point of
its own orbit under the homeomorphism group prevents the homeomorphism group from being a
topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_anticompact_accPt_orbit [T1Space X]
    [TotallySeparatedSpace X] [AnticompactSpace X] (x : X)
    (hacc : ∀ V : Set X, IsOpen V → x ∈ V → ∃ y ∈ V, y ≠ x ∧ ∃ e : X ≃ₜ X, e x = y) :
    ¬ CompactOpenHomeoGroup X := by
  apply not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit x
  rintro z ⟨e₀, rfl⟩ K V hK hV hz
  have hfin : (K \ {e₀ x}).Finite := (AnticompactSpace.finite_of_isCompact K hK).sdiff
  have hO : IsOpen (e₀ ⁻¹' (V ∩ (K \ {e₀ x})ᶜ)) :=
    (hV.inter hfin.isClosed.isOpen_compl).preimage e₀.continuous
  obtain ⟨y, hy, hyx, e, rfl⟩ := hacc _ hO ⟨hz, fun h ↦ h.2 rfl⟩
  refine ⟨e₀ (e x), hy.1, fun hK' ↦ hy.2 ⟨hK', fun h ↦ hyx (e₀.injective h)⟩,
    e.trans e₀, rfl⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.BridgeTreeHomeoFixed
section _Consolidated_003

/-!
# Fixed points of homeomorphisms of bridge trees

The complement of an ultrafilter-large set of apexes is totally disconnected.
Pruning one prescribed point per root still leaves a nontrivial connected set over
any large set of roots. A colouring argument makes this applicable to the images
of the apexes under a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.TreeFixedPoint

private def colour (r g : ℕ → ℕ) (n : ℕ) : Prop :=
  if _ : r (g n) < r n then ¬ colour r g (g n) else False
termination_by r n

private theorem colour_step (r g : ℕ → ℕ) (n : ℕ) (h : r (g n) < r n) :
    colour r g n ↔ ¬ colour r g (g n) := by
  rw [colour, dite_eq_left h]

/-- A map on the natural numbers has no nontrivial edges inside some large set. -/
private theorem sparse (g : ℕ → ℕ) :
    ∃ D ∈ freeU, ∀ n ∈ D, g n ∈ D → g n = n := by
  have split : ∃ P : ℕ → Prop, ∀ᶠ n in freeU, g n ≠ n → (P n ↔ ¬ P (g n)) := by
    rcases freeU.mem_or_compl_mem {n | g n < n} with hd | hu
    · refine ⟨colour id g, ?_⟩
      exact mem_of_superset hd fun n hn _ ↦ colour_step id g n hn
    · refine ⟨fun n ↦ ∀ᶠ k in freeU, colour (k - ·) g n, ?_⟩
      refine mem_of_superset hu fun n hn hne ↦ ?_
      have hlt := lt_of_le_of_ne (le_of_not_gt hn) (Ne.symm hne)
      rw [← Ultrafilter.eventually_not]
      apply eventually_congr
      have hk : ∀ᶠ k in freeU, n < k :=
        mem_freeU_of_cofinite ((finite_Iic n).subset fun _ h ↦ Nat.le_of_not_lt h)
      filter_upwards [hk] with k hk'
      exact colour_step (k - ·) g n (by omega)
  obtain ⟨P, hP⟩ := split
  rcases freeU.mem_or_compl_mem {n | P n} with hp | hp
  · refine ⟨_, freeU.inter_mem hp hP, fun n hn hg ↦ ?_⟩
    exact by_contra fun hne ↦ (hn.2 hne).mp hn.1 hg.1
  · refine ⟨_, freeU.inter_mem hp hP, fun n hn hg ↦ ?_⟩
    exact by_contra fun hne ↦ hn.1 ((hn.2 hne).mpr hg.1)

/-- A tree has the homeomorphism fixed-point property if deleting a large set of apexes
leaves a totally disconnected space, but one can retain a connected set over any large
set of roots while omitting one prescribed non-root point per root. -/
theorem of_pruning {X : Type*} [TopologicalSpace X] (a : ℕ → X) (root : X → ℕ)
    (ha : Function.Injective a)
    (hdel : ∀ D ∈ freeU, IsTotallyDisconnected (a '' D)ᶜ)
    (hprune : ∀ D ∈ freeU, ∀ u : ℕ → X, (∀ n, u n ≠ a n) →
      ∃ S : Set X, IsPreconnected S ∧ (∀ n ∈ D, a n ∈ S) ∧
        ∀ x ∈ S, root x ∈ D ∧ x ≠ u (root x)) : HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ?_⟩
  by_contra! hfix
  obtain ⟨D, hD, hs⟩ := sparse (fun n ↦ root (f (a n)))
  obtain ⟨S, hc, hmem, hn⟩ := hprune D hD (fun n ↦ f (a n)) (fun n ↦ hfix (a n))
  have hsub : f.symm '' S ⊆ (a '' D)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨n, hnD, he⟩
    have he' : f (a n) = x := by rw [he, f.apply_symm_apply]
    subst x
    obtain ⟨hi, hne⟩ := hn _ hx
    exact hne (congrArg (fun j ↦ f (a j)) (hs n hnD hi).symm)
  have hsing := hdel D hD _ hsub (hc.image f.symm f.symm.continuous.continuousOn)
  obtain ⟨n, hnD⟩ := freeU.nonempty_of_mem hD
  obtain ⟨m, hmD, hmn⟩ := freeU.nonempty_of_mem
    (freeU.inter_mem hD (compl_singleton_mem_freeU n))
  exact hmn (ha (f.symm.injective (hsing (mem_image_of_mem _ (hmem m hmD))
    (mem_image_of_mem _ (hmem n hnD)))))

end TopologyByExample.TreeFixedPoint

open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type}

private def apexRoot : BiconnectedBridgeTree B → ℕ
  | .apex n => n
  | .base _ => 0
  | .child w _ => apexRoot w

private theorem thin_rows {D : Set ℕ} (hD : D ∈ freeU) (w x : BiconnectedBridgeTree B) :
    ∃ E ∈ freeU, E ⊆ D ∧ ∀ r : BiconnectedBridge.Ord, r.val ∈ keep E → child w r ≠ x := by
  by_cases h : ∃ r, child w r = x
  · obtain ⟨r, rfl⟩ := h
    obtain ⟨n, z, hz⟩ := (eq_neg_or_slice r.val).resolve_left r.property.1
    refine ⟨_, freeU.inter_mem hD (compl_singleton_mem_freeU n), inter_subset_left, ?_⟩
    rintro q hq he
    cases he
    rw [hz, slice_mem_keep] at hq
    exact hq.2 rfl
  · exact ⟨D, hD, Subset.rfl, fun r _ he ↦ h ⟨r, he⟩⟩

variable [TopologicalSpace B]

/-- Over a totally disconnected seed, every homeomorphism of the bridge tree
has a fixed point. -/
theorem homeomorphismFixedPointProperty [TotallyDisconnectedSpace B] :
    HomeomorphismFixedPointProperty (BiconnectedBridgeTree B) := by
  apply TreeFixedPoint.of_pruning apex apexRoot apex_injective
    (fun _ hD ↦ isTotallyDisconnected_compl_apex hD)
  intro D hD u hu
  let S := {w : BiconnectedBridgeTree B | apexRoot w ∈ D ∧ w ≠ u (apexRoot w)}
  have hmem (n : ℕ) (hn : n ∈ D) : apex n ∈ S := ⟨hn, (hu n).symm⟩
  refine ⟨S, isPreconnected_iff_preconnectedSpace.mpr ?_, hmem, fun _ h ↦ h⟩
  have visit {V : Set S} (hV : IsClopen V) (w : S) (hw : w ∈ V) :
      {n | ∃ hn : n ∈ D, (⟨apex n, hmem n hn⟩ : S) ∈ V} ∈ freeU := by
    obtain ⟨E, hE, hED, havoid⟩ := thin_rows hD w.val (u (apexRoot w.val))
    let φ (z : keep E) : S := ⟨copy w.val z.val, by
      rcases bridge_cases z.val with hz | ⟨n, hz⟩ | ⟨r, hz⟩
      · rw [hz, copy_neg]
        exact w.property
      · rw [hz, copy_topPt]
        exact hmem n (hED (show topPt n ∈ keep E by rw [← hz]; exact z.property))
      · rw [hz, copy_ord]
        exact ⟨w.property.1, havoid r (by rw [← hz]; exact z.property)⟩⟩
    have hφ : Continuous φ := ((continuous_copy w.val).comp continuous_subtypeVal).subtype_mk _
    have h0 : φ ⟨neg, neg_mem_keep E⟩ = w := Subtype.ext (copy_neg _)
    have h := mem_freeU_of_isClopen hE (hV.preimage hφ)
      (show φ ⟨neg, neg_mem_keep E⟩ ∈ V by rwa [h0])
    refine mem_of_superset h ?_
    rintro n ⟨hn, hv⟩
    have he : φ ⟨topPt n, hn⟩ = ⟨apex n, hmem n (hED hn)⟩ := Subtype.ext (copy_topPt _ _)
    exact ⟨hED hn, he ▸ hv⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro V hV
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨n, ⟨_, h⟩, ⟨_, h'⟩⟩ := freeU.nonempty_of_mem
    (freeU.inter_mem (visit hV x hx) (visit hV.compl y hy))
  exact h' h

end TopologyByExample.BiconnectedBridgeTree

namespace TopologyByExample.BridgeProfiles

attribute [local instance] TychonoffCorkscrew.scatteredSpace
  DeletedTychonoffCorkscrew.totallySeparatedSpace

/-- The bridge tree over the Tychonoff corkscrew has the homeomorphism fixed-point property. -/
theorem Corkscrew.homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty Corkscrew :=
  BiconnectedBridgeTree.homeomorphismFixedPointProperty

/-- The bridge tree over the Tychonoff corkscrew and Balogh's space has the homeomorphism
fixed-point property. -/
theorem CorkscrewBalogh.homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty CorkscrewBalogh :=
  BiconnectedBridgeTree.homeomorphismFixedPointProperty

/-- The bridge tree over the deleted corkscrew has the homeomorphism fixed-point property. -/
theorem DeletedCorkscrew.homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty DeletedCorkscrew :=
  BiconnectedBridgeTree.homeomorphismFixedPointProperty

/-- The bridge tree over the deleted corkscrew and Balogh's space has the homeomorphism
fixed-point property. -/
theorem DeletedCorkscrewBalogh.homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.homeomorphismFixedPointProperty

end TopologyByExample.BridgeProfiles

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.BroomOrbits
section _Consolidated_004

/-!
# Finite orbit decompositions for the brooms

Parametrize the closed broom by distance along the horizontal axis and
slope. The motion fixes the midpoint and preserves the missing half-open
segment of the infinite broom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function
open scoped OnePoint unitInterval

namespace TopologyByExample.HomeoGroups

/-- Inside an open interval, any point can be moved to any other by a
homeomorphism of the line fixing the exterior pointwise. -/
theorem move_in_interval {a b x y : ℝ} (hx : x ∈ Ioo a b) (hy : y ∈ Ioo a b) :
    ∃ h : ℝ ≃ₜ ℝ, h x = y ∧ ∀ z, z ∉ Ioo a b → h z = z := by
  let J := Ioo a b
  let S := {t ∈ J | ∃ h : ℝ ≃ₜ ℝ, h x = t ∧ ∀ z, z ∉ J → h z = z}
  have hs : x ∈ S := ⟨hx,Homeomorph.refl _,rfl,fun _ _ ↦ rfl⟩
  have hlocal (t) (ht : t ∈ J) : ∃ U, IsOpen U ∧ t ∈ U ∧ U ⊆ J ∧
      ∀ u ∈ U, t ∈ S ↔ u ∈ S := by
    obtain ⟨U,ho,hu,hsu,h⟩ := real_slh.out t _ isOpen_Ioo ht
    refine ⟨U,ho,hu,hsu,fun u hU ↦ ?_⟩
    have hm (v) (hv : v ∈ U) (w) (hw : w ∈ U) (hvs : v ∈ S) : w ∈ S := by
      obtain ⟨f,hf,hf'⟩ := hvs.2
      obtain ⟨g,hg,hg'⟩ := h v hv w hw
      refine ⟨hsu hw,f.trans g,by simp [hf,hg],fun z hz ↦ ?_⟩
      exact (congrArg g (hf' z hz)).trans (hg' z (fun h' ↦ hz (hsu h')))
    exact ⟨hm t hu u hU,hm u hU t hu⟩
  have hso : IsOpen S := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨U,ho,hu,_,h⟩ := hlocal t ht.1
    exact Filter.mem_of_superset (ho.mem_nhds hu) fun u hu ↦ (h u hu).mp ht
  have hco : IsOpen (J \ S) := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨U,ho,hu,hsub,h⟩ := hlocal t ht.1
    exact Filter.mem_of_superset (ho.mem_nhds hu)
      fun u hu ↦ ⟨hsub hu,fun hh ↦ ht.2 ((h u hu).mpr hh)⟩
  by_cases h : y ∈ S
  · exact h.2
  obtain ⟨z,_,hz,_,hn⟩ := isPreconnected_Ioo S (J \ S) hso hco
    (fun t ht ↦ (em (t ∈ S)).imp_right (fun h ↦ ⟨ht,h⟩)) ⟨x,hx,hs⟩ ⟨y,hy,hy,h⟩
  exact (hn hz).elim

/-- A finite labelling whose fibres lie in orbits suffices. -/
theorem finite_orbits_of_labels {X A : Type*} [TopologicalSpace X] [Finite A] (c : X → A)
    (h : ∀ x y, c x = c y → ∃ e : X ≃ₜ X, e x = y) : FinitelyManyOrbitsSpace X := by
  refine ⟨Finite.of_injective (fun q : Quotient (homeoOrbitSetoid X) ↦ c q.out) ?_⟩
  intro q r he
  exact q.out_eq.symm.trans ((Quotient.sound (h _ _ he)).trans r.out_eq)

private theorem descend {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (q : X → Y) (hq : IsQuotientMap q) (e : X ≃ₜ X)
    (hf : ∀ x y, q x = q y ↔ q (e x) = q (e y)) :
    ∃ g : Y ≃ₜ Y, ∀ x, g (q x) = q (e x) := by
  choose s hs using hq.surjective
  let F := q ∘ e ∘ s
  let G := q ∘ e.symm ∘ s
  have hF (x) : F (q x) = q (e x) := (hf _ _).mp (hs _)
  have hG (x) : G (q x) = q (e.symm x) := (hf _ _).mpr (by simp [hs])
  have hc : Continuous F := hq.continuous_iff.mpr
    ((hq.continuous.comp e.continuous).congr fun x ↦ (hF x).symm)
  have hd : Continuous G := hq.continuous_iff.mpr
    ((hq.continuous.comp e.symm.continuous).congr fun x ↦ (hG x).symm)
  refine ⟨⟨⟨F,G,?_,?_⟩,hc,hd⟩,hF⟩
  · intro y
    obtain ⟨x,rfl⟩ := hq.surjective y
    rw [hF,hG,e.symm_apply_apply]
  · intro y
    obtain ⟨x,rfl⟩ := hq.surjective y
    rw [hG,hF,e.apply_symm_apply]

namespace BroomOrbits

private noncomputable def code (x : I) : Fin 5 :=
  if x.val = 0 then 0 else if x.val < 1/2 then 1 else if x.val = 1/2 then 2
  else if x.val < 1 then 3 else 4

private theorem motion {x y : I} (h : code x = code y) :
    ∃ e : I ≃ₜ I, e x = y ∧ ∀ z, code (e z) = code z := by
  have hx := x.property
  have hy := y.property
  have hcases : x = y ∨ (x.val ∈ Ioo (0 : ℝ) (1/2) ∧ y.val ∈ Ioo 0 (1/2)) ∨
      (x.val ∈ Ioo (1/2 : ℝ) 1 ∧ y.val ∈ Ioo (1/2) 1) := by
    simp only [code] at h
    simp only [Subtype.ext_iff,mem_Ioo]
    split_ifs at h <;> norm_num at h <;> grind
  rcases hcases with rfl|hc
  · exact ⟨Homeomorph.refl _,rfl,fun _ ↦ rfl⟩
  have hm : ∃ J : Set ℝ, x.val ∈ J ∧ y.val ∈ J ∧
      (J = Ioo 0 (1/2) ∨ J = Ioo (1/2) 1) :=
    hc.elim (fun h ↦ ⟨_,h.1,h.2,Or.inl rfl⟩) (fun h ↦ ⟨_,h.1,h.2,Or.inr rfl⟩)
  obtain ⟨J,hxJ,hyJ,hJ⟩ := hm
  obtain ⟨f,hf,hs⟩ : ∃ f : ℝ ≃ₜ ℝ, f x = y.val ∧ ∀ z, z ∉ J → f z = z := by
    rcases hJ with rfl|rfl <;> exact move_in_interval hxJ hyJ
  have hsub : J ⊆ I := by
    rcases hJ with rfl|rfl <;> intro z hz <;> exact ⟨by linarith [hz.1],by linarith [hz.2]⟩
  have hm (z) (hz : z ∈ J) : f z ∈ J := by
    by_contra hn
    exact hn ((f.injective (hs _ hn)).symm ▸ hz)
  have he (z) : z ∈ I ↔ f z ∈ I := by
    by_cases hz : z ∈ J
    · exact iff_of_true (hsub hz) (hsub (hm _ hz))
    rw [hs _ hz]
  refine ⟨f.subtype he,Subtype.ext hf,fun z ↦ ?_⟩
  by_cases hz : z.val ∈ J
  · have hw := hm _ hz
    change (if f z = 0 then 0 else if f z < 1/2 then 1 else if f z = 1/2 then 2
      else if f z < 1 then 3 else 4 : Fin 5) = code z
    unfold code
    rcases hJ with rfl|rfl <;> simp only [mem_Ioo] at hz hw <;> split_ifs <;> grind
  · exact congrArg code (Subtype.ext (hs _ hz))


open Broom

private abbrev D := I × FortSpaces.harmonicSet

private noncomputable def q (p : D) : ClosedInfiniteBroom :=
  ⟨spread (p.1,p.2),closedInfiniteBroom_eq.symm.subset
    ⟨(p.1.val,p.2.val),⟨p.1.property,p.2.property⟩,rfl⟩⟩

private theorem quotient : IsQuotientMap q := by
  have : CompactSpace FortSpaces.harmonicSet :=
    isCompact_iff_compactSpace.mp FortSpaces.isCompact_harmonicSet
  have hc : Continuous q := (continuous_spread.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  refine hc.isClosedMap.isQuotientMap hc ?_
  intro x
  obtain ⟨⟨t,s⟩,⟨ht,hs⟩,he⟩ := closedInfiniteBroom_eq.subset x.property
  exact ⟨(⟨t,ht⟩,⟨s,hs⟩),Subtype.ext he⟩

private theorem code_zero (x : I) : code x = 0 ↔ x.val = 0 := by
  unfold code
  split_ifs <;> simp_all

private theorem fibres (p r : D) :
    q p = q r ↔ p = r ∨ code p.1 = 0 ∧ code r.1 = 0 := by
  rw [code_zero,code_zero]
  constructor
  · intro he
    have ht : p.1.val = r.1.val := congrArg (fun y ↦ y.val.1) he
    have hs : p.1.val * p.2.val = r.1.val * r.2.val := congrArg (fun y ↦ y.val.2) he
    by_cases hz : p.1.val = 0
    · exact Or.inr ⟨hz,ht.symm.trans hz⟩
    rw [← ht] at hs
    exact Or.inl (Prod.ext (Subtype.ext ht) (Subtype.ext (mul_left_cancel₀ hz hs)))
  · rintro (rfl|⟨hp,hr⟩)
    · rfl
    · exact Subtype.ext (by simp [q,spread,hp,hr])

private theorem slope_motion (s t : FortSpaces.harmonicSet) (he : s.val = 0 ↔ t.val = 0) :
    ∃ f : FortSpaces.harmonicSet ≃ₜ FortSpaces.harmonicSet, f s = t ∧
      ∀ z, (f z).val = 0 ↔ z.val = 0 := by
  obtain ⟨e,he0⟩ := FortSpaces.exists_homeomorph_harmonicSet (X := ℕ)
  have h (z : FortSpaces.harmonicSet) : e.symm z = ∞ ↔ z.val = 0 := by
    rw [e.symm_apply_eq,Subtype.ext_iff,he0]
  obtain ⟨g,hg,hg'⟩ : ∃ g : OnePoint ℕ ≃ₜ OnePoint ℕ, g (e.symm s) = e.symm t ∧ g ∞ = ∞ := by
    have h' := (h s).trans (he.trans (h t).symm)
    generalize e.symm s = x, e.symm t = y at *
    induction x using OnePoint.rec with
    | infty => exact ⟨Homeomorph.refl _, (h'.mp rfl).symm, rfl⟩
    | coe a =>
      induction y using OnePoint.rec with
      | infty => exact (OnePoint.coe_ne_infty a (h'.mpr rfl)).elim
      | coe b =>
        let f := (Equiv.swap a b).toHomeomorphOfContinuousOpen continuous_of_discreteTopology
          (fun _ _ ↦ isOpen_discrete _)
        exact ⟨f.onePointCongr,congrArg (fun k : ℕ ↦ (k : OnePoint ℕ))
          (Equiv.swap_apply_left a b),rfl⟩
  refine ⟨(e.symm.trans g).trans e,by simp [hg],fun z ↦ ?_⟩
  change (e (g (e.symm z))).val = 0 ↔ _
  rw [← h, ← h z, e.symm_apply_apply]
  exact ⟨fun hz ↦ g.injective (hz.trans hg'.symm),fun hz ↦ hz.symm ▸ hg'⟩

private noncomputable def label (x : D) := (code x.1,decide (x.2.val = 0))

private theorem finite_restriction (S : Set ClosedInfiniteBroom)
    (hS : ∀ p r, label p = label r → (q p ∈ S ↔ q r ∈ S)) :
    FinitelyManyOrbitsSpace S := by
  choose s hs using quotient.surjective
  refine finite_orbits_of_labels (fun x : S ↦ label (s x.val)) ?_
  intro x y h
  obtain ⟨f,hf,hfc⟩ := motion (congrArg Prod.fst h :
    code (s x.val).1 = code (s y.val).1)
  obtain ⟨g,hg,hgc⟩ := slope_motion (s x.val).2 (s y.val).2
    (by simpa [label] using congrArg Prod.snd h)
  let F : D ≃ₜ D := f.prodCongr g
  have hl (p) : label p = label (F p) :=
    Prod.ext (hfc _).symm (by simp [label,F,hgc])
  have he (p r) : q p = q r ↔ q (F p) = q (F r) := by
    rw [fibres,fibres,F.injective.eq_iff]
    exact or_congr Iff.rfl (by simp [F,hfc])
  obtain ⟨H,hH⟩ := descend q quotient F he
  have hsub (z) : z ∈ S ↔ H z ∈ S := by
    obtain ⟨p,rfl⟩ := quotient.surjective z
    rw [hH]
    exact hS _ _ (hl p)
  refine ⟨H.subtype hsub,Subtype.ext ?_⟩
  change H x.val = y.val
  have hq : F (s x.val) = s y.val := Prod.ext hf hg
  exact (congrArg H (hs x.val)).symm.trans ((hH _).trans
    ((congrArg q hq).trans (hs y.val)))

private theorem half_code (x : I) : 1/2 < x.val ↔ code x = 3 ∨ code x = 4 := by
  unfold code
  split_ifs <;> norm_num <;> grind

private theorem mem_infinite (p : D) :
    (q p).val ∈ infiniteBroom ↔
      (code p.1 = 3 ∨ code p.1 = 4) ∨ p.2.val ≠ 0 ∨ code p.1 = 0 := by
  rw [← half_code,code_zero,infiniteBroom_eq]
  refine (and_iff_right (q p).property).trans ?_
  change ((1/2 < p.1.val ∨ p.1.val * p.2.val ≠ 0) ∨ p.1.val ≤ 0) ↔ _
  rw [mul_ne_zero_iff,show p.1.val ≤ 0 ↔ p.1.val = 0 from
    ⟨fun h ↦ le_antisymm h p.1.property.1,fun h ↦ h.le⟩]
  tauto

/-- The closed infinite broom has finitely many homeomorphism orbits. -/
theorem closed_finitelyManyOrbits : FinitelyManyOrbitsSpace ClosedInfiniteBroom :=
  (Homeomorph.finitelyManyOrbitsSpace_iff (Homeomorph.Set.univ _)).mp
    (finite_restriction univ (by simp))

/-- The infinite broom has finitely many homeomorphism orbits. -/
theorem infinite_finitelyManyOrbits : FinitelyManyOrbitsSpace InfiniteBroom := by
  let S := {x : ClosedInfiniteBroom | x.val ∈ infiniteBroom}
  let e : S ≃ₜ InfiniteBroom :=
    { toFun := fun x ↦ ⟨x.val.val,x.property⟩
      invFun := fun x ↦ ⟨⟨x.val,infiniteBroom_subset x.property⟩,x.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  refine (Homeomorph.finitelyManyOrbitsSpace_iff e).mp (finite_restriction S ?_)
  intro p r h
  simp only [label,Prod.mk.injEq,decide_eq_decide] at h
  simp only [S,mem_ofPred_eq,mem_infinite,h.1,ne_eq,h.2]

end BroomOrbits

end TopologyByExample.HomeoGroups

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompactOpenTranslates
section _Consolidated_005

/-!
# Permuting the translates of a compact open set

Let K be a compact open neighbourhood of the identity in a topological group G.
The map sending x to xK is locally constant. Its fibres form a clopen partition,
and translations identify any two fibres. Thus each permutation of the labels lifts
to a homeomorphism of G. If all homeomorphisms have finite order, there can only be
finitely many labels. Finitely many translates of K then cover G.

A locally compact zero-dimensional group has such a neighbourhood K. Consequently a
disconnected strongly 2-homogeneous, strongly locally homogeneous space with a torsion
homeomorphism group that is a topological group in the compact-open topology is compact as
soon as it admits a topological group structure.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.HomeoGroups

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

private def tile (K : Set G) (x : G) : Set G := {z | x⁻¹ * z ∈ K}

private theorem tile_locallyConstant {K : Set G} (hk : IsCompact K) (ho : IsOpen K) :
    ∀ x : G, ∀ᶠ y in 𝓝 x, tile K y = tile K x := by
  obtain ⟨U, V, hu, _, h1, hV, hsub⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (1 : G))) hk (ho.preimage continuous_mul) (by
      rintro ⟨x, y⟩ ⟨hx, hy⟩
      change x = 1 at hx
      change x * y ∈ K
      simpa [hx] using hy)
  have hmul {a b : G} (ha : a ∈ U) (hb : b ∈ K) : a * b ∈ K :=
    hsub (show (a, b) ∈ U ×ˢ V from ⟨ha, hV hb⟩)
  intro x
  have hxy : ∀ᶠ y in 𝓝 x, x⁻¹ * y ∈ U :=
    (continuous_const.mul continuous_id).continuousAt.eventually
      (hu.mem_nhds (show x⁻¹ * id x ∈ U by simpa using h1 (mem_singleton 1)))
  have hyx : ∀ᶠ y in 𝓝 x, y⁻¹ * x ∈ U :=
    (continuous_inv.mul continuous_const).continuousAt.eventually
      (hu.mem_nhds (show x⁻¹ * x ∈ U by simpa using h1 (mem_singleton 1)))
  filter_upwards [hxy, hyx] with y hxy hyx
  ext z
  change y⁻¹ * z ∈ K ↔ x⁻¹ * z ∈ K
  constructor
  · intro hz
    simpa [mul_assoc] using hmul hxy hz
  · intro hz
    simpa [mul_assoc] using hmul hyx hz

/-- If every homeomorphism of a topological group has finite order, the existence of
a compact open neighbourhood of the identity implies compactness of the whole group. -/
theorem compact_of_torsion_compact_open [TorsionHomeomorphismGroup G]
    {K : Set G} (hk : IsCompact K) (ho : IsOpen K) (h1 : 1 ∈ K) : CompactSpace G := by
  classical
  let I := range (tile K)
  let q : G → I := rangeFactorization (tile K)
  let r : I → G := rangeSplitting (tile K)
  have hr (i : I) : tile K (r i) = i.val := apply_rangeSplitting _ _
  have hq (x : G) : ∀ᶠ y in 𝓝 x, q y = q x :=
    (tile_locallyConstant hk ho x).mono
      fun _ hy ↦ Subtype.ext hy
  let F (σ : Equiv.Perm I) (x : G) := r (σ (q x)) * (r (q x))⁻¹ * x
  have proj (σ : Equiv.Perm I) (x : G) : q (F σ x) = σ (q x) := by
    apply Subtype.ext
    change tile K (F σ x) = _
    rw [← hr (σ (q x))]
    have he : tile K x = tile K (r (q x)) := (hr (q x)).symm
    ext z
    have eq := Set.ext_iff.mp he (r (q x) * (r (σ (q x)))⁻¹ * z)
    simpa [tile, F, mul_assoc] using eq
  have inv (σ : Equiv.Perm I) (x : G) : F σ.symm (F σ x) = x := by
    change r (σ.symm (q (F σ x))) * (r (q (F σ x)))⁻¹ * F σ x = x
    simp only [proj, Equiv.symm_apply_apply]
    simp [F, mul_assoc]
  have cont (σ : Equiv.Perm I) : Continuous (F σ) := by
    apply continuous_iff_continuousAt.mpr
    intro x
    refine (Homeomorph.mulLeft (r (σ (q x)) * (r (q x))⁻¹)).continuous.continuousAt.congr ?_
    filter_upwards [hq x] with y hy
    simp [F, hy]
  let : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  have : TorsionHomeomorphismGroup I := by
    refine ⟨fun σ ↦ ?_⟩
    let f : G ≃ₜ G := ⟨⟨F σ.toEquiv, F σ.toEquiv.symm, inv σ.toEquiv, inv σ.toEquiv.symm⟩,
      cont _, cont _⟩
    obtain ⟨n, hn, hf⟩ := TorsionHomeomorphismGroup.out f
    have hpow (x : G) (m : ℕ) : q (f^[m] x) = σ^[m] (q x) := by
      induction m with
      | zero => rfl
      | succ m ih =>
        rw [iterate_succ_apply', iterate_succ_apply']
        exact (proj σ.toEquiv (f^[m] x)).trans (congrArg σ ih)
    refine ⟨n, hn, ?_⟩
    funext i
    obtain ⟨x, rfl⟩ : ∃ x, q x = i := rangeFactorization_surjective i
    rw [← hpow, hf]
    rfl
  have : Finite I := discrete_torsionHomeo_finite
  have cover : (⋃ i : I, (fun y ↦ r i * y) '' K) = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ tile K (r (q x)) := by
      rw [hr]
      change x⁻¹ * x ∈ K
      simpa using h1
    exact mem_iUnion.mpr ⟨q x, (r (q x))⁻¹ * x, hx, mul_inv_cancel_left _ _⟩
  exact ⟨cover ▸ isCompact_iUnion fun i ↦ hk.image (continuous_const.mul continuous_id)⟩

end TopologyByExample.HomeoGroups

namespace TopologyByExample.HomeoGroups

/-- A locally compact zero-dimensional topological group whose homeomorphisms all have finite
order is compact. -/
theorem compactSpace_of_locallyCompact_zeroDimensional_torsion {G : Type*} [TopologicalSpace G]
    [Group G] [IsTopologicalGroup G] [LocallyCompactSpace G] [ZeroDimensionalSpace G]
    [TorsionHomeomorphismGroup G] : CompactSpace G := by
  obtain ⟨K, hK, hk, _⟩ := exists_compact_subset isOpen_univ (mem_univ (1 : G))
  have hb := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := G)).mp ‹_›
  obtain ⟨U, hU, hu, hsub⟩ := hb.exists_subset_of_mem_open hk isOpen_interior
  exact compact_of_torsion_compact_open
    (hK.of_isClosed_subset hU.1 (hsub.trans interior_subset)) hU.2 hu

variable {X : Type*} [TopologicalSpace X]

/-- A locally compact zero-dimensional space that admits a topological group structure and whose
homeomorphisms all have finite order is compact. -/
theorem compactSpace_of_admitsTopologicalGroupStructure_locallyCompact_zeroDimensional_torsion
    [AdmitsTopologicalGroupStructure X] [LocallyCompactSpace X] [ZeroDimensionalSpace X]
    [TorsionHomeomorphismGroup X] : CompactSpace X := by
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact compactSpace_of_locallyCompact_zeroDimensional_torsion

/-- A disconnected strongly 2-homogeneous, strongly locally homogeneous space that admits a
topological group structure, whose homeomorphism group is torsion and is a topological group in
the compact-open topology, is compact. -/
theorem compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup
    [StronglyTwoHomogeneousSpace X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X] [AdmitsTopologicalGroupStructure X]
    (hd : ¬ PreconnectedSpace X) : CompactSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : ZeroDimensionalSpace X := slh_totallySeparated_zeroDimensional
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : LocallyCompactSpace X :=
    locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
  exact compactSpace_of_admitsTopologicalGroupStructure_locallyCompact_zeroDimensional_torsion

end TopologyByExample.HomeoGroups

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.HomeomorphismGroupExamples2
section _Consolidated_006

/-!
# Additional landmark space evaluations for homeomorphism group properties

This file establishes homeomorphism-group properties for a second collection of landmark spaces:
the circle (`Circle`), Cantor space (`ℕ → Bool`), Baire space (`ℕ → ℕ`), the rationals (`ℚ`),
the two-sphere (`S²`), the real projective plane (`ℝP²`), the half-open interval (`[0, 1)`),
and the dyadic solenoid (`DyadicSolenoid.Space`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.HomeoGroups

/-! ### 1. One-point compactification lift and Circle (`S¹`) -/

/-- Lift an autohomeomorphism of `X` to `OnePoint X` fixing `∞`. -/
def onePointHomeoLift {X : Type*} [TopologicalSpace X] (f : X ≃ₜ X) :
    OnePoint X ≃ₜ OnePoint X :=
  let e : OnePoint X ≃ OnePoint X := Equiv.optionCongr f.toEquiv
  { toEquiv := e
    continuous_toFun := by
      rw [continuous_def]
      intro s hs
      by_cases hinf : (OnePoint.infty : OnePoint X) ∈ s
      · have hmem : (OnePoint.infty : OnePoint X) ∈ e ⁻¹' s := hinf
        change IsOpen (e ⁻¹' s)
        rw [OnePoint.isOpen_iff_of_mem hmem]
        rw [OnePoint.isOpen_iff_of_mem hinf] at hs
        have hcompl : ((OnePoint.some : X → OnePoint X) ⁻¹' (e ⁻¹' s))ᶜ =
            f ⁻¹' ((OnePoint.some : X → OnePoint X) ⁻¹' s)ᶜ := by ext x; rfl
        rw [hcompl]
        exact ⟨hs.1.preimage f.continuous, f.isCompact_preimage.2 hs.2⟩
      · have hnot : (OnePoint.infty : OnePoint X) ∉ e ⁻¹' s := hinf
        change IsOpen (e ⁻¹' s)
        rw [OnePoint.isOpen_iff_of_notMem hnot]
        rw [OnePoint.isOpen_iff_of_notMem hinf] at hs
        have hpre : (OnePoint.some : X → OnePoint X) ⁻¹' (e ⁻¹' s) =
            f ⁻¹' ((OnePoint.some : X → OnePoint X) ⁻¹' s) := by ext x; rfl
        rw [hpre]
        exact hs.preimage f.continuous
    continuous_invFun := by
      rw [continuous_def]
      intro s hs
      by_cases hinf : (OnePoint.infty : OnePoint X) ∈ s
      · have hmem : (OnePoint.infty : OnePoint X) ∈ e.symm ⁻¹' s := hinf
        change IsOpen (e.symm ⁻¹' s)
        rw [OnePoint.isOpen_iff_of_mem hmem]
        rw [OnePoint.isOpen_iff_of_mem hinf] at hs
        have hcompl : ((OnePoint.some : X → OnePoint X) ⁻¹' (e.symm ⁻¹' s))ᶜ =
            f.symm ⁻¹' ((OnePoint.some : X → OnePoint X) ⁻¹' s)ᶜ := by ext x; rfl
        rw [hcompl]
        exact ⟨hs.1.preimage f.symm.continuous, f.symm.isCompact_preimage.2 hs.2⟩
      · have hnot : (OnePoint.infty : OnePoint X) ∉ e.symm ⁻¹' s := hinf
        change IsOpen (e.symm ⁻¹' s)
        rw [OnePoint.isOpen_iff_of_notMem hnot]
        rw [OnePoint.isOpen_iff_of_notMem hinf] at hs
        have hpre : (OnePoint.some : X → OnePoint X) ⁻¹' (e.symm ⁻¹' s) =
            f.symm ⁻¹' ((OnePoint.some : X → OnePoint X) ⁻¹' s) := by ext x; rfl
        rw [hpre]
        exact hs.preimage f.symm.continuous }

/-- `Circle` is strongly 2-homogeneous (via rotations and `OnePoint ℝ ≃ₜ Circle`). -/
theorem circle_stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace Circle := by
  obtain ⟨e⟩ := TopologyByExample.Circle.nonempty_onePoint_real_homeomorph
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  let z₀ : Circle := e OnePoint.infty
  let r₁ : Circle ≃ₜ Circle := Homeomorph.mulLeft (z₀ * x₁⁻¹)
  let r₂ : Circle ≃ₜ Circle := Homeomorph.mulLeft (y₁ * z₀⁻¹)
  have hr₁ : r₁ x₁ = z₀ := by change (z₀ * x₁⁻¹) * x₁ = z₀; group
  have hr₂ : r₂ z₀ = y₁ := by change (y₁ * z₀⁻¹) * z₀ = y₁; group
  have hne₁ : e.symm (r₁ x₂) ≠ OnePoint.infty := fun heq ↦ by
    have : r₁ x₂ = z₀ := by rw [← e.apply_symm_apply (r₁ x₂), heq]
    exact hx (r₁.injective (hr₁.trans this.symm))
  have hne₂ : e.symm (r₂.symm y₂) ≠ OnePoint.infty := fun heq ↦ by
    have : r₂.symm y₂ = z₀ := by rw [← e.apply_symm_apply (r₂.symm y₂), heq]
    have hy2 : y₂ = y₁ := by rw [← r₂.apply_symm_apply y₂, this, hr₂]
    exact hy hy2.symm
  obtain ⟨u, hu⟩ := OnePoint.ne_infty_iff_exists.1 hne₁
  obtain ⟨v, hv⟩ := OnePoint.ne_infty_iff_exists.1 hne₂
  let t : OnePoint ℝ ≃ₜ OnePoint ℝ := onePointHomeoLift (Homeomorph.addRight (v - u))
  let h : Circle ≃ₜ Circle := ((r₁.trans e.symm).trans t).trans (e.trans r₂)
  refine ⟨h, ?_, ?_⟩
  · change r₂ (e (t (e.symm (r₁ x₁)))) = y₁
    rw [hr₁, e.symm_apply_apply]
    change r₂ (e OnePoint.infty) = y₁
    exact hr₂
  · change r₂ (e (t (e.symm (r₁ x₂)))) = y₂
    rw [← hu]
    have htu : t (OnePoint.some u) = OnePoint.some v := by
      change OnePoint.some (u + (v - u)) = OnePoint.some v
      congr 1; ring
    rw [htu, hv, e.apply_symm_apply, r₂.apply_symm_apply]

/-- `Circle` is strongly locally homogeneous (via `OnePoint ℝ ≃ₜ Circle` and `real_slh`). -/
theorem circle_slh : StronglyLocallyHomogeneousSpace Circle := by
  obtain ⟨e⟩ := TopologyByExample.Circle.nonempty_onePoint_real_homeomorph
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  let z₀ : Circle := e (OnePoint.some (0 : ℝ))
  let rot : Circle ≃ₜ Circle := Homeomorph.mulLeft (z₀ * x⁻¹)
  have hrx : rot x = z₀ := by change (z₀ * x⁻¹) * x = z₀; group
  let W' : Set ℝ := (fun t : ℝ ↦ e (OnePoint.some t)) ⁻¹' (rot.symm ⁻¹' W)
  have hW'o : IsOpen W' := (hWo.preimage rot.symm.continuous).preimage
    (e.continuous.comp OnePoint.continuous_coe)
  have h0W' : (0 : ℝ) ∈ W' := by
    change rot.symm (e (OnePoint.some (0 : ℝ))) ∈ W
    have : rot.symm z₀ = x := by rw [← hrx, rot.symm_apply_apply]
    rwa [this]
  obtain ⟨U, hUo, h0U, hUW', hUslh⟩ := real_slh.out 0 W' hW'o h0W'
  let V : Set Circle := rot.symm '' (e '' (OnePoint.some '' U))
  have hVo : IsOpen V :=
    rot.symm.isOpenMap _ (e.isOpenMap _ (OnePoint.isOpenEmbedding_coe.isOpenMap _ hUo))
  have hxV : x ∈ V := by
    refine ⟨z₀, ⟨OnePoint.some 0, ⟨0, h0U, rfl⟩, rfl⟩, ?_⟩
    rw [← hrx, rot.symm_apply_apply]
  have hVW : V ⊆ W := by
    rintro _ ⟨_, ⟨_, ⟨t, htU, rfl⟩, rfl⟩, rfl⟩
    exact hUW' htU
  refine ⟨V, hVo, hxV, hVW, fun a ha b hb ↦ ?_⟩
  obtain ⟨_, ⟨_, ⟨u, huU, rfl⟩, rfl⟩, rfl⟩ := ha
  obtain ⟨_, ⟨_, ⟨v, hvU, rfl⟩, rfl⟩, rfl⟩ := hb
  obtain ⟨f, hfu, hfsupp⟩ := hUslh u huU v hvU
  let h : Circle ≃ₜ Circle :=
    ((rot.trans e.symm).trans (onePointHomeoLift f)).trans (e.trans rot.symm)
  refine ⟨h, ?_, fun z hz ↦ ?_⟩
  · change rot.symm (e (onePointHomeoLift f (e.symm (rot (rot.symm (e (OnePoint.some u))))))) =
      rot.symm (e (OnePoint.some v))
    rw [rot.apply_symm_apply, e.symm_apply_apply]
    change rot.symm (e (OnePoint.some (f u))) = rot.symm (e (OnePoint.some v))
    rw [hfu]
  · change rot.symm (e (onePointHomeoLift f (e.symm (rot z)))) = z
    cases hrz : e.symm (rot z) with
    | infty =>
      change rot.symm (e OnePoint.infty) = z
      rw [← hrz, e.apply_symm_apply, rot.symm_apply_apply]
    | coe t =>
      have htU : t ∉ U := fun ht ↦ hz ⟨e (OnePoint.some t),
        ⟨OnePoint.some t, ⟨t, ht, rfl⟩, rfl⟩,
        by rw [← hrz, e.apply_symm_apply, rot.symm_apply_apply]⟩
      change rot.symm (e (OnePoint.some (f t))) = z
      rw [hfsupp t htU]
      rw [← hrz, e.apply_symm_apply, rot.symm_apply_apply]

/-- `Circle` does not have a torsion homeomorphism group
(conjugate `x ↦ x + 1` via `OnePoint ℝ`). -/
theorem circle_not_torsion : ¬TorsionHomeomorphismGroup Circle := by
  obtain ⟨e⟩ := TopologyByExample.Circle.nonempty_onePoint_real_homeomorph
  intro htor
  let h : Circle ≃ₜ Circle :=
    (e.symm.trans (onePointHomeoLift (Homeomorph.addRight (1 : ℝ)))).trans e
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hpow : ∀ m : ℕ, (h : Circle → Circle)^[m] (e (OnePoint.some (0 : ℝ))) =
      e (OnePoint.some (m : ℝ)) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih]
      change e (onePointHomeoLift (Homeomorph.addRight (1 : ℝ))
          (e.symm (e (OnePoint.some (m : ℝ))))) =
        e (OnePoint.some ((m + 1 : ℕ) : ℝ))
      rw [e.symm_apply_apply]
      change e (OnePoint.some ((m : ℝ) + 1)) = e (OnePoint.some ((m + 1 : ℕ) : ℝ))
      push_cast; rfl
  have h0 := (hpow n).symm.trans (congrFun hiter (e (OnePoint.some (0 : ℝ))))
  have h1 : (n : ℝ) = 0 := OnePoint.coe_injective (e.injective h0)
  have : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.2 hn
  linarith

/-! ### 2. Cantor space (`ℕ → Bool`) and Baire space (`ℕ → ℕ`) -/

/-- General coordinatewise-cylinder swap homeomorphism on `ℕ → α` for discrete `α`. -/
def piDiscreteCylinderSwap {α : Type*} [TopologicalSpace α] [DiscreteTopology α]
    (N : ℕ) (a b : ℕ → α) : (ℕ → α) ≃ₜ (ℕ → α) := by
  classical
  let ca (x : ℕ → α) : Prop := ∀ i ∈ Finset.range N, x i = a i
  let cb (x : ℕ → α) : Prop := ∀ i ∈ Finset.range N, x i = b i
  let f (x : ℕ → α) : ℕ → α :=
    if ca x then fun k ↦ if k < N then b k else Equiv.swap (a k) (b k) (x k)
    else if cb x then fun k ↦ if k < N then a k else Equiv.swap (a k) (b k) (x k)
    else x
  have hca_clopen : IsClopen {x : ℕ → α | ca x} := by
    have heq : {x : ℕ → α | ca x} = ⋂ i ∈ Finset.range N, (fun x : ℕ → α ↦ x i) ⁻¹' {a i} := by
      ext x; simp [ca]
    rw [heq]
    exact ⟨isClosed_biInter fun i _ ↦ (isClosed_discrete {a i}).preimage (continuous_apply i),
      (Finset.range N).finite_toSet.isOpen_biInter fun i _ ↦
        (isOpen_discrete {a i}).preimage (continuous_apply i)⟩
  have hcb_clopen : IsClopen {x : ℕ → α | cb x} := by
    have heq : {x : ℕ → α | cb x} = ⋂ i ∈ Finset.range N, (fun x : ℕ → α ↦ x i) ⁻¹' {b i} := by
      ext x; simp [cb]
    rw [heq]
    exact ⟨isClosed_biInter fun i _ ↦ (isClosed_discrete {b i}).preimage (continuous_apply i),
      (Finset.range N).finite_toSet.isOpen_biInter fun i _ ↦
        (isOpen_discrete {b i}).preimage (continuous_apply i)⟩
  have hf_inv : Involutive f := fun x ↦ by
    by_cases hax : ca x
    · have hfx : f x = fun k ↦ if k < N then b k else Equiv.swap (a k) (b k) (x k) := by
        simp only [f, hax, ↓reduceIte]
      have hfa : cb (f x) := fun i hi ↦ by rw [hfx]; simp [Finset.mem_range.1 hi]
      by_cases hab : ∀ i ∈ Finset.range N, a i = b i
      · have hcfa : ca (f x) := fun i hi ↦ by rw [hfa i hi, hab i hi]
        ext k
        have hffx : f (f x) = fun k ↦ if k < N then b k else Equiv.swap (a k) (b k) (f x k) := by
          simp only [f, hcfa, ↓reduceIte]
        rw [hffx, hfx]
        by_cases hk : k < N
        · simp only [hk, ↓reduceIte]
          rw [hax k (Finset.mem_range.2 hk), hab k (Finset.mem_range.2 hk)]
        · simp only [hk, ↓reduceIte]
          rw [← Equiv.symm_swap (a k) (b k)]; exact (Equiv.swap (a k) (b k)).symm_apply_apply (x k)
      · have hcfa : ¬ca (f x) := fun h ↦ hab fun i hi ↦ by rw [← h i hi, hfa i hi]
        ext k
        have hffx : f (f x) = fun k ↦ if k < N then a k else Equiv.swap (a k) (b k) (f x k) := by
          simp only [f, hcfa, hfa, ↓reduceIte]
        rw [hffx, hfx]
        by_cases hk : k < N
        · simp only [hk, ↓reduceIte]
          exact (hax k (Finset.mem_range.2 hk)).symm
        · simp only [hk, ↓reduceIte]
          rw [← Equiv.symm_swap (a k) (b k)]; exact (Equiv.swap (a k) (b k)).symm_apply_apply (x k)
    · by_cases hbx : cb x
      · have hfx : f x = fun k ↦ if k < N then a k else Equiv.swap (a k) (b k) (x k) := by
          simp only [f, hax, hbx, ↓reduceIte]
        have hfb : ca (f x) := fun i hi ↦ by rw [hfx]; simp [Finset.mem_range.1 hi]
        ext k
        have hffx : f (f x) = fun k ↦ if k < N then b k else Equiv.swap (a k) (b k) (f x k) := by
          simp only [f, hfb, ↓reduceIte]
        rw [hffx, hfx]
        by_cases hk : k < N
        · simp only [hk, ↓reduceIte]
          exact (hbx k (Finset.mem_range.2 hk)).symm
        · simp only [hk, ↓reduceIte]
          rw [← Equiv.symm_swap (a k) (b k)]; exact (Equiv.swap (a k) (b k)).symm_apply_apply (x k)
      · simp only [f, hax, hbx, ↓reduceIte]
  have hf_cont : Continuous f := by
    refine continuous_pi fun k ↦ ?_
    have hfk : (fun x ↦ f x k) = fun x ↦
        if ca x then (if k < N then b k else Equiv.swap (a k) (b k) (x k))
        else if cb x then (if k < N then a k else Equiv.swap (a k) (b k) (x k))
        else x k := funext fun x ↦ by
      by_cases h1 : ca x
      · simp only [f, h1, ↓reduceIte]
      · by_cases h2 : cb x
        · simp only [f, h1, h2, ↓reduceIte]
        · simp only [f, h1, h2, ↓reduceIte]
    rw [hfk]
    have h1 : Continuous (fun x : ℕ → α ↦
        if k < N then b k else Equiv.swap (a k) (b k) (x k)) := by
      by_cases hk : k < N
      · simp only [hk, ↓reduceIte]; exact continuous_const
      · simp only [hk, ↓reduceIte]
        exact continuous_of_discreteTopology.comp (continuous_apply k)
    have h2 : Continuous (fun x : ℕ → α ↦
        if k < N then a k else Equiv.swap (a k) (b k) (x k)) := by
      by_cases hk : k < N
      · simp only [hk, ↓reduceIte]; exact continuous_const
      · simp only [hk, ↓reduceIte]
        exact continuous_of_discreteTopology.comp (continuous_apply k)
    refine Continuous.if (fun x hx ↦ False.elim (by
      rw [hca_clopen.frontier_eq] at hx; exact hx)) h1 ?_
    exact Continuous.if (fun x hx ↦ False.elim (by
      rw [hcb_clopen.frontier_eq] at hx; exact hx)) h2 (continuous_apply k)
  exact
    { toEquiv := hf_inv.toPerm f
      continuous_toFun := hf_cont
      continuous_invFun := hf_cont }

theorem piDiscreteCylinderSwap_apply_left {α : Type*} [TopologicalSpace α] [DiscreteTopology α]
    (N : ℕ) (a b : ℕ → α) : piDiscreteCylinderSwap N a b a = b := by
  classical
  ext k
  change (if ∀ i ∈ Finset.range N, a i = a i then
      fun k ↦ if k < N then b k else Equiv.swap (a k) (b k) (a k) else _) k = b k
  have h1 : ∀ i ∈ Finset.range N, a i = a i := fun _ _ ↦ rfl
  rw [ite_eq_left_iff.2 fun h ↦ absurd h1 h]
  by_cases hk : k < N
  · exact ite_eq_left_iff.2 fun h ↦ absurd hk h
  · rw [ite_eq_right_iff.2 fun h ↦ absurd h hk]
    exact Equiv.swap_apply_left (a k) (b k)

theorem piDiscreteCylinderSwap_apply_outside {α : Type*} [TopologicalSpace α] [DiscreteTopology α]
    (N : ℕ) (a b z : ℕ → α)
    (hza : ¬∀ i ∈ Finset.range N, z i = a i) (hzb : ¬∀ i ∈ Finset.range N, z i = b i) :
    piDiscreteCylinderSwap N a b z = z := by
  classical
  change (if ∀ i ∈ Finset.range N, z i = a i then _
    else if ∀ i ∈ Finset.range N, z i = b i then _ else z) = z
  simp only [hza, hzb, ↓reduceIte]

/-- For any discrete type `α`, `ℕ → α` is strongly locally homogeneous. -/
theorem piDiscrete_slh {α : Type*} [TopologicalSpace α] [DiscreteTopology α] :
    StronglyLocallyHomogeneousSpace (ℕ → α) := by
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  rw [isOpen_pi_iff] at hWo
  obtain ⟨I, u, hu, hIW⟩ := hWo x hxW
  let N : ℕ := I.sup id + 1
  let U : Set (ℕ → α) := ⋂ i ∈ Finset.range N, (fun y : ℕ → α ↦ y i) ⁻¹' {x i}
  have hUo : IsOpen U := (Finset.range N).finite_toSet.isOpen_biInter fun i _ ↦
    (isOpen_discrete {x i}).preimage (continuous_apply i)
  have hxU : x ∈ U := by simp [U]
  have hUW : U ⊆ W := fun y hy ↦ hIW fun i hiI ↦ by
    have hiN : i ∈ Finset.range N :=
      Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := id) hiI))
    have hyi : y i = x i := mem_iInter₂.1 hy i hiN
    rw [hyi]
    exact (hu i hiI).2
  refine ⟨U, hUo, hxU, hUW, fun a ha b hb ↦ ?_⟩
  refine ⟨piDiscreteCylinderSwap N a b, piDiscreteCylinderSwap_apply_left N a b, fun z hz ↦ ?_⟩
  have ha_eq : ∀ i ∈ Finset.range N, a i = x i := fun i hi ↦ mem_iInter₂.1 ha i hi
  have hb_eq : ∀ i ∈ Finset.range N, b i = x i := fun i hi ↦ mem_iInter₂.1 hb i hi
  exact piDiscreteCylinderSwap_apply_outside N a b z
    (fun h ↦ hz (mem_iInter₂.2 fun i hi ↦ (h i hi).trans (ha_eq i hi)))
    (fun h ↦ hz (mem_iInter₂.2 fun i hi ↦ (h i hi).trans (hb_eq i hi)))

/-- For any discrete type `α`, `ℕ → α` is strongly 2-homogeneous. -/
theorem piDiscrete_stronglyTwoHomogeneous {α : Type*} [TopologicalSpace α] [DiscreteTopology α] :
    StronglyTwoHomogeneousSpace (ℕ → α) := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  let g : (ℕ → α) ≃ₜ (ℕ → α) := piDiscreteCylinderSwap 0 x₁ y₁
  have hg₁ : g x₁ = y₁ := piDiscreteCylinderSwap_apply_left 0 x₁ y₁
  have hne₁ : g x₂ ≠ y₁ := fun heq ↦ hx (g.injective (hg₁.trans heq.symm))
  obtain ⟨i₁, hi₁⟩ : ∃ i, g x₂ i ≠ y₁ i := by
    by_contra hall; push Not at hall; exact hne₁ (funext hall)
  obtain ⟨i₂, hi₂⟩ : ∃ i, y₂ i ≠ y₁ i := by
    by_contra hall; push Not at hall; exact hy (funext hall).symm
  let N := max i₁ i₂ + 1
  let f : (ℕ → α) ≃ₜ (ℕ → α) := piDiscreteCylinderSwap N (g x₂) y₂
  refine ⟨g.trans f, ?_, ?_⟩
  · change f (g x₁) = y₁
    rw [hg₁]
    exact piDiscreteCylinderSwap_apply_outside N (g x₂) y₂ y₁
      (fun h ↦ hi₁ (h i₁ (Finset.mem_range.2 (by omega))).symm)
      (fun h ↦ hi₂ (h i₂ (Finset.mem_range.2 (by omega))).symm)
  · exact piDiscreteCylinderSwap_apply_left N (g x₂) y₂

/-- `ℕ → Bool` (Cantor space) is strongly locally homogeneous. -/
theorem cantor_slh : StronglyLocallyHomogeneousSpace (ℕ → Bool) := piDiscrete_slh

/-- `ℕ → Bool` (Cantor space) is strongly 2-homogeneous. -/
theorem cantor_stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace (ℕ → Bool) :=
  piDiscrete_stronglyTwoHomogeneous

/-- `ℕ → ℕ` (Baire space) is strongly locally homogeneous. -/
theorem baire_slh : StronglyLocallyHomogeneousSpace (ℕ → ℕ) := piDiscrete_slh

/-- `ℕ → ℕ` (Baire space) is strongly 2-homogeneous. -/
theorem baire_stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace (ℕ → ℕ) :=
  piDiscrete_stronglyTwoHomogeneous

/-- Helper clopen involutions for `baire_not_compactOpenHomeoGroup`. -/
private def baireShear1 (I : Finset ℕ) (N M : ℕ) (hNI : N ∉ I) : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) :=
  let c (x : ℕ → ℕ) : Prop := ∀ i ∈ I, x i = 0
  let f (x : ℕ → ℕ) : ℕ → ℕ :=
    if c x then Function.update x N (Equiv.swap 0 (M + 1) (x N)) else x
  have hc_clopen : IsClopen {x : ℕ → ℕ | c x} := by
    have heq : {x : ℕ → ℕ | c x} = ⋂ i ∈ I, (fun x : ℕ → ℕ ↦ x i) ⁻¹' {0} := by ext x; simp [c]
    rw [heq]
    exact ⟨isClosed_biInter fun i _ ↦ (isClosed_discrete {0}).preimage (continuous_apply i),
      I.finite_toSet.isOpen_biInter fun i _ ↦ (isOpen_discrete {0}).preimage (continuous_apply i)⟩
  have hf_inv : Involutive f := fun x ↦ by
    by_cases hcx : c x
    · have hfx : f x = Function.update x N (Equiv.swap 0 (M + 1) (x N)) := by
        simp only [f, hcx, ↓reduceIte]
      have hcf : c (f x) := fun i hi ↦ by
        have hiN : i ≠ N := fun h ↦ hNI (h ▸ hi)
        rw [hfx, Function.update_of_ne hiN]
        exact hcx i hi
      have hffx : f (f x) = Function.update (f x) N (Equiv.swap 0 (M + 1) (f x N)) := by
        simp only [f, hcf, ↓reduceIte]
      ext k
      rw [hffx, hfx]
      by_cases hk : k = N
      · subst hk
        rw [Function.update_self, Function.update_self]
        rw [← Equiv.symm_swap 0 (M + 1)]; exact (Equiv.swap 0 (M + 1)).symm_apply_apply (x k)
      · rw [Function.update_of_ne hk, Function.update_of_ne hk]
    · simp only [f, hcx, ↓reduceIte]
  have hf_cont : Continuous f := by
    refine continuous_pi fun k ↦ ?_
    by_cases hk : k = N
    · subst hk
      have hfk : (fun x ↦ f x k) = fun x ↦
          if c x then Equiv.swap 0 (M + 1) (x k) else x k := funext fun x ↦ by
        by_cases h : c x <;> simp only [f, h, ↓reduceIte, Function.update_self]
      rw [hfk]
      exact Continuous.if (fun x hx ↦ False.elim (by rw [hc_clopen.frontier_eq] at hx; exact hx))
        (continuous_of_discreteTopology.comp (continuous_apply k)) (continuous_apply k)
    · have hfk : (fun x ↦ f x k) = fun x ↦ x k := funext fun x ↦ by
        by_cases h : c x <;> simp only [f, h, ↓reduceIte, Function.update_of_ne hk]
      rw [hfk]; exact continuous_apply k
  { toEquiv := hf_inv.toPerm f
    continuous_toFun := hf_cont
    continuous_invFun := hf_cont }

private def baireShear2 (N M : ℕ) (hN0 : N ≠ 0) : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) :=
  let f (x : ℕ → ℕ) : ℕ → ℕ :=
    if x N = M + 1 then Function.update x 0 (Equiv.swap 0 1 (x 0)) else x
  have hf_inv : Involutive f := fun x ↦ by
    by_cases h : x N = M + 1
    · have hfx : f x = Function.update x 0 (Equiv.swap 0 1 (x 0)) := by simp only [f, h, ↓reduceIte]
      have h2 : f x N = M + 1 := by rw [hfx, Function.update_of_ne hN0]; exact h
      have hffx : f (f x) = Function.update (f x) 0 (Equiv.swap 0 1 (f x 0)) := by
        simp only [f, h2, ↓reduceIte]
      ext k
      rw [hffx, hfx]
      by_cases hk : k = 0
      · subst hk
        rw [Function.update_self, Function.update_self]
        rw [← Equiv.symm_swap 0 1]; exact (Equiv.swap 0 1).symm_apply_apply (x 0)
      · rw [Function.update_of_ne hk, Function.update_of_ne hk]
    · simp only [f, h, ↓reduceIte]
  have hf_cont : Continuous f := by
    refine continuous_pi fun k ↦ ?_
    by_cases hk : k = 0
    · subst hk
      have hfk : (fun x ↦ f x 0) = fun x ↦
          if x N = M + 1 then Equiv.swap 0 1 (x 0) else x 0 := funext fun x ↦ by
        by_cases h : x N = M + 1 <;> simp only [f, h, ↓reduceIte, Function.update_self]
      rw [hfk]
      have hcl : IsClopen {x : ℕ → ℕ | x N = M + 1} := by
        have heq : {x : ℕ → ℕ | x N = M + 1} = (fun x : ℕ → ℕ ↦ x N) ⁻¹' {M + 1} := rfl
        rw [heq]
        exact ⟨(isClosed_discrete {M + 1}).preimage (continuous_apply N),
         (isOpen_discrete {M + 1}).preimage (continuous_apply N)⟩
      exact Continuous.if (fun x hx ↦ False.elim (by rw [hcl.frontier_eq] at hx; exact hx))
        (continuous_of_discreteTopology.comp (continuous_apply 0)) (continuous_apply 0)
    · have hfk : (fun x ↦ f x k) = fun x ↦ x k := funext fun x ↦ by
        by_cases h : x N = M + 1 <;> simp only [f, h, ↓reduceIte, Function.update_of_ne hk]
      rw [hfk]; exact continuous_apply k
  { toEquiv := hf_inv.toPerm f
    continuous_toFun := hf_cont
    continuous_invFun := hf_cont }

/-- Composition is discontinuous in `Homeo_{co}(ℕ → ℕ)` (Baire space). -/
theorem baire_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup (ℕ → ℕ) := by
  intro hco
  let : TopologicalSpace ((ℕ → ℕ) ≃ₜ (ℕ → ℕ)) := compactOpenHomeoTopology (ℕ → ℕ)
  let U₀ : Set (ℕ → ℕ) := {x : ℕ → ℕ | x 0 = 0}
  have hU₀o : IsOpen U₀ := (isOpen_discrete {0}).preimage (continuous_apply 0)
  let W : Set ((ℕ → ℕ) ≃ₜ (ℕ → ℕ)) :=
    Homeomorph.toContinuousMap ⁻¹' {f : C(ℕ → ℕ, ℕ → ℕ) | MapsTo f {(0 : ℕ → ℕ)} U₀}
  have hWo : IsOpen W :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU₀o).preimage continuous_induced_dom
  have hreflW : (Homeomorph.refl (ℕ → ℕ), Homeomorph.refl (ℕ → ℕ)) ∈
      (fun p : ((ℕ → ℕ) ≃ₜ (ℕ → ℕ)) × ((ℕ → ℕ) ≃ₜ (ℕ → ℕ)) ↦ p.1.trans p.2) ⁻¹' W := by
    simp [W, MapsTo, U₀]
  have hcomp_open : IsOpen
      ((fun p : ((ℕ → ℕ) ≃ₜ (ℕ → ℕ)) × ((ℕ → ℕ) ≃ₜ (ℕ → ℕ)) ↦ p.1.trans p.2) ⁻¹' W) :=
    hWo.preimage hco.continuous_comp
  rw [isOpen_prod_iff] at hcomp_open
  obtain ⟨A, B, hAo, hBo, hreflA, hreflB, hAB⟩ := hcomp_open _ _ hreflW
  let A' := A ∩ B
  have hA'o : IsOpen A' := hAo.inter hBo
  have hreflA' : Homeomorph.refl (ℕ → ℕ) ∈ A' := ⟨hreflA, hreflB⟩
  rw [isOpen_induced_iff] at hA'o
  obtain ⟨V, hVo, hVA'⟩ := hA'o
  have hreflV : (Homeomorph.refl (ℕ → ℕ)).toContinuousMap ∈ V := by
    rw [← hVA'] at hreflA'; exact hreflA'
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set (ℕ → ℕ)) (U : Set (ℕ → ℕ)) ↦ {f : C(ℕ → ℕ, ℕ → ℕ) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  have hKU : ∀ s : S, ∃ K U : Set (ℕ → ℕ),
      IsCompact K ∧ IsOpen U ∧ s.val = {f : C(ℕ → ℕ, ℕ → ℕ) | MapsTo f K U} :=
    fun s ↦ by obtain ⟨K, hK, U, hU, hse⟩ := hSsub s.property; exact ⟨K, U, hK, hU, hse.symm⟩
  choose Kf Uf hKf hUf hs_eq using hKU
  have : Finite S := hSfin.to_subtype
  let K : Set (ℕ → ℕ) := ⋃ s : S, Kf s
  have hKcmp : IsCompact K := isCompact_iUnion hKf
  classical
  let G : Set (ℕ → ℕ) := ⋂ s : S, if (0 : ℕ → ℕ) ∈ Kf s then Uf s else (Kf s)ᶜ
  have hGo : IsOpen G := isOpen_iInter_of_finite fun s ↦ by
    by_cases h0 : (0 : ℕ → ℕ) ∈ Kf s
    · simp only [h0, ↓reduceIte]; exact hUf s
    · simp only [h0, ↓reduceIte]; exact (hKf s).isClosed.isOpen_compl
  have h0G : (0 : ℕ → ℕ) ∈ G := by
    refine mem_iInter.2 fun s ↦ ?_
    by_cases h0 : (0 : ℕ → ℕ) ∈ Kf s
    · simp only [h0, ↓reduceIte]
      have hid := hreflS s.val s.property
      change (Homeomorph.refl _).toContinuousMap ∈ s.val at hid
      rw [hs_eq s] at hid
      exact hid h0
    · simp only [h0, ↓reduceIte]; exact h0
  rw [isOpen_pi_iff] at hGo
  obtain ⟨I, u, hu, hIG⟩ := hGo 0 h0G
  let N : ℕ := (insert 0 I).sup id + 1
  have hN0 : N ≠ 0 := by
    have : 0 ≤ (insert 0 I).sup id := Finset.le_sup (f := id) (Finset.mem_insert_self 0 I)
    omega
  have hNI : N ∉ I := fun hmem ↦ by
    have : N ≤ (insert 0 I).sup id := Finset.le_sup (f := id) (Finset.mem_insert_of_mem hmem)
    omega
  have hKN_fin : ((fun x : ℕ → ℕ ↦ x N) '' K).Finite :=
    (hKcmp.image (continuous_apply N)).finite_of_discrete
  let M : ℕ := hKN_fin.toFinset.sup id
  have hM : ∀ x ∈ K, x N ≤ M := fun x hx ↦
    Finset.le_sup (f := id) (hKN_fin.mem_toFinset.2 ⟨x, hx, rfl⟩)
  let g : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) := baireShear1 I N M hNI
  let f : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) := baireShear2 N M hN0
  have hgS : g.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    let si : S := ⟨s, hs⟩
    change g.toContinuousMap ∈ si.val
    rw [hs_eq si]
    intro x hxK
    by_cases hxI : ∀ i ∈ I, x i = 0
    · have hxC : x ∈ (I : Set ℕ).pi u := fun i hi ↦ by
        rw [hxI i hi]; exact (hu i hi).2
      have hgxC : g x ∈ (I : Set ℕ).pi u := fun i hi ↦ by
        have hiN : i ≠ N := fun h ↦ hNI (h ▸ hi)
        have hgi : g x i = 0 := by
          change (if ∀ j ∈ I, x j = 0 then
            Function.update x N (Equiv.swap 0 (M + 1) (x N)) else x) i = 0
          rw [ite_eq_left_iff.2 fun h ↦ absurd hxI h, Function.update_of_ne hiN]
          exact hxI i hi
        rw [hgi]; exact (hu i hi).2
      have h0in : (0 : ℕ → ℕ) ∈ Kf si := by
        by_contra h0not
        have hmem := mem_iInter.1 (hIG hxC) si
        simp only [h0not, ↓reduceIte] at hmem
        exact hmem hxK
      have hmem := mem_iInter.1 (hIG hgxC) si
      simp only [h0in, ↓reduceIte] at hmem
      exact hmem
    · have hgx : g x = x := by
        change (if ∀ j ∈ I, x j = 0 then _ else x) = x
        exact ite_eq_right_iff.2 fun h ↦ absurd h hxI
      change g x ∈ Uf si
      rw [hgx]
      have hid := hreflS s hs
      change (Homeomorph.refl _).toContinuousMap ∈ si.val at hid
      rw [hs_eq si] at hid
      exact hid hxK
  have hfS : f.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    let si : S := ⟨s, hs⟩
    change f.toContinuousMap ∈ si.val
    rw [hs_eq si]
    intro x hxK
    have hle : x N ≤ M := hM x (mem_iUnion.2 ⟨si, hxK⟩)
    have hne : x N ≠ M + 1 := by omega
    have hfx : f x = x := by
      change (if x N = M + 1 then _ else x) = x
      exact ite_eq_right_iff.2 fun h ↦ absurd h hne
    change f x ∈ Uf si
    rw [hfx]
    have hid := hreflS s hs
    change (Homeomorph.refl _).toContinuousMap ∈ si.val at hid
    rw [hs_eq si] at hid
    exact hid hxK
  have hgA' : g ∈ A' := by rw [← hVA']; exact hSV hgS
  have hfA' : f ∈ A' := by rw [← hVA']; exact hSV hfS
  have hgfW : g.trans f ∈ W := hAB (mk_mem_prod hgA'.1 hfA'.2)
  have h0eq : (f (g 0)) 0 = 0 := hgfW (mem_singleton _)
  have hg0N : g 0 N = M + 1 := by
    have h0I : ∀ j ∈ I, (0 : ℕ → ℕ) j = 0 := fun _ _ ↦ rfl
    change (if ∀ j ∈ I, (0 : ℕ → ℕ) j = 0 then
      Function.update (0 : ℕ → ℕ) N (Equiv.swap 0 (M + 1) ((0 : ℕ → ℕ) N)) else 0) N = M + 1
    rw [ite_eq_left_iff.2 fun h ↦ absurd h0I h, Function.update_self]
    exact Equiv.swap_apply_left 0 (M + 1)
  have hg00 : g 0 0 = 0 := by
    have h0I : ∀ j ∈ I, (0 : ℕ → ℕ) j = 0 := fun _ _ ↦ rfl
    change (if ∀ j ∈ I, (0 : ℕ → ℕ) j = 0 then
      Function.update (0 : ℕ → ℕ) N (Equiv.swap 0 (M + 1) ((0 : ℕ → ℕ) N)) else 0) 0 = 0
    rw [ite_eq_left_iff.2 fun h ↦ absurd h0I h, Function.update_of_ne hN0.symm]
    rfl
  have hfg0 : (f (g 0)) 0 = 1 := by
    change (if g 0 N = M + 1 then Function.update (g 0) 0 (Equiv.swap 0 1 (g 0 0)) else g 0) 0 = 1
    rw [ite_eq_left_iff.2 fun h ↦ absurd hg0N h, Function.update_self, hg00]
    exact Equiv.swap_apply_left 0 1
  omega

/-! ### 3. Rational numbers (`ℚ`) -/

private lemma continuous_ratCast_real : Continuous ((↑) : ℚ → ℝ) := by
  rw [Metric.continuous_iff]
  intro x ε hε
  exact ⟨ε, hε, fun y hy ↦ by rwa [Rat.dist_eq] at hy⟩

/-- `ℚ` admits a topological group structure (`(ℚ, +)`). -/
theorem rat_admitsGroup : AdmitsTopologicalGroupStructure ℚ :=
  letI : Group ℚ := inferInstanceAs (Group (Multiplicative ℚ))
  ⟨this, { continuous_mul := continuous_add, continuous_inv := continuous_neg }⟩

/-- `ℚ` is strongly 2-homogeneous (via rational affine homeomorphisms). -/
theorem rat_stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace ℚ := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  let a : ℚ := (y₂ - y₁) / (x₂ - x₁)
  have ha : a ≠ 0 := div_ne_zero (sub_ne_zero.2 hy.symm) (sub_ne_zero.2 hx.symm)
  let h : ℚ ≃ₜ ℚ := (Homeomorph.mulLeft₀ a ha).trans (Homeomorph.addRight (y₁ - a * x₁))
  refine ⟨h, ?_, ?_⟩
  · change a * x₁ + (y₁ - a * x₁) = y₁; ring
  · change a * x₂ + (y₁ - a * x₁) = y₂
    have hdx : x₂ - x₁ ≠ 0 := sub_ne_zero.2 hx.symm
    have : a * (x₂ - x₁) = y₂ - y₁ := div_mul_cancel₀ _ hdx
    linarith

/-- Piecewise-linear bump homeomorphism of `ℚ` supported on `(c, d)` sending `a ↦ b`. -/
private def ratBumpHomeo {c d a b : ℚ} (hca : c < a) (had : a < d) (hcb : c < b) (hbd : b < d) :
    ℚ ≃ₜ ℚ :=
  let f : ℚ → ℚ := fun t ↦
    if t ≤ c then t
    else if t ≤ a then c + ((b - c) / (a - c)) * (t - c)
    else if t ≤ d then b + ((d - b) / (d - a)) * (t - a)
    else t
  let g : ℚ → ℚ := fun t ↦
    if t ≤ c then t
    else if t ≤ b then c + ((a - c) / (b - c)) * (t - c)
    else if t ≤ d then a + ((d - a) / (d - b)) * (t - b)
    else t
  have h1pos : 0 < (b - c) / (a - c) := div_pos (sub_pos.2 hcb) (sub_pos.2 hca)
  have h2pos : 0 < (d - b) / (d - a) := div_pos (sub_pos.2 hbd) (sub_pos.2 had)
  have h1pos' : 0 < (a - c) / (b - c) := div_pos (sub_pos.2 hca) (sub_pos.2 hcb)
  have h2pos' : 0 < (d - a) / (d - b) := div_pos (sub_pos.2 had) (sub_pos.2 hbd)
  have hca0 : a - c ≠ 0 := (sub_pos.2 hca).ne'
  have hcb0 : b - c ≠ 0 := (sub_pos.2 hcb).ne'
  have had0 : d - a ≠ 0 := (sub_pos.2 had).ne'
  have hbd0 : d - b ≠ 0 := (sub_pos.2 hbd).ne'
  have hcf : Continuous f := by
    have hg1 : Continuous (fun t : ℚ ↦ if t ≤ d then b + ((d - b) / (d - a)) * (t - a) else t) := by
      refine Continuous.if_le (by fun_prop) continuous_id continuous_id continuous_const ?_
      intro t ht; rw [ht]; field_simp [had0]; ring
    have hg2 : Continuous (fun t : ℚ ↦ if t ≤ a then c + ((b - c) / (a - c)) * (t - c) else
        if t ≤ d then b + ((d - b) / (d - a)) * (t - a) else t) := by
      refine Continuous.if_le (by fun_prop) hg1 continuous_id continuous_const ?_
      intro t ht; rw [ht]; simp only [had.le, ↓reduceIte]; field_simp [hca0]; ring
    refine Continuous.if_le continuous_id hg2 continuous_id continuous_const ?_
    intro t ht; rw [ht]; simp only [hca.le, ↓reduceIte]; ring
  have hcg : Continuous g := by
    have hg1 : Continuous (fun t : ℚ ↦ if t ≤ d then a + ((d - a) / (d - b)) * (t - b) else t) := by
      refine Continuous.if_le (by fun_prop) continuous_id continuous_id continuous_const ?_
      intro t ht; rw [ht]; field_simp [hbd0]; ring
    have hg2 : Continuous (fun t : ℚ ↦ if t ≤ b then c + ((a - c) / (b - c)) * (t - c) else
        if t ≤ d then a + ((d - a) / (d - b)) * (t - b) else t) := by
      refine Continuous.if_le (by fun_prop) hg1 continuous_id continuous_const ?_
      intro t ht; rw [ht]; simp only [hbd.le, ↓reduceIte]; field_simp [hcb0]; ring
    refine Continuous.if_le continuous_id hg2 continuous_id continuous_const ?_
    intro t ht; rw [ht]; simp only [hcb.le, ↓reduceIte]; ring
  have hfg : LeftInverse g f := fun t ↦ by
    by_cases htc : t ≤ c
    · simp [f, g, htc]
    · by_cases hta : t ≤ a
      · have h1 : c < c + ((b - c) / (a - c)) * (t - c) := by
          have := mul_pos h1pos (sub_pos.2 (not_le.1 htc)); linarith
        have h2 : c + ((b - c) / (a - c)) * (t - c) ≤ b := by
          have : ((b - c) / (a - c)) * (t - c) ≤ ((b - c) / (a - c)) * (a - c) :=
            mul_le_mul_of_nonneg_left (sub_le_sub_right hta c) h1pos.le
          rw [div_mul_cancel₀ _ hca0] at this; linarith
        simp only [f, g, htc, hta, not_le.2 h1, h2, ↓reduceIte]
        field_simp [hca0, hcb0]; ring
      · by_cases htd : t ≤ d
        · have h1 : b < b + ((d - b) / (d - a)) * (t - a) := by
            have := mul_pos h2pos (sub_pos.2 (not_le.1 hta)); linarith
          have h2 : b + ((d - b) / (d - a)) * (t - a) ≤ d := by
            have : ((d - b) / (d - a)) * (t - a) ≤ ((d - b) / (d - a)) * (d - a) :=
              mul_le_mul_of_nonneg_left (sub_le_sub_right htd a) h2pos.le
            rw [div_mul_cancel₀ _ had0] at this; linarith
          have h1c : c < b + ((d - b) / (d - a)) * (t - a) := hcb.trans h1
          simp only [f, g, htc, hta, htd, not_le.2 h1c, not_le.2 h1, h2, ↓reduceIte]
          field_simp [had0, hbd0]; ring
        · have htb : ¬t ≤ b := fun h ↦ htd (h.trans hbd.le)
          simp [f, g, htc, hta, htd, htb]
  have hgf : RightInverse g f := fun t ↦ by
    by_cases htc : t ≤ c
    · simp [f, g, htc]
    · by_cases htb : t ≤ b
      · have h1 : c < c + ((a - c) / (b - c)) * (t - c) := by
          have := mul_pos h1pos' (sub_pos.2 (not_le.1 htc)); linarith
        have h2 : c + ((a - c) / (b - c)) * (t - c) ≤ a := by
          have : ((a - c) / (b - c)) * (t - c) ≤ ((a - c) / (b - c)) * (b - c) :=
            mul_le_mul_of_nonneg_left (sub_le_sub_right htb c) h1pos'.le
          rw [div_mul_cancel₀ _ hcb0] at this; linarith
        simp only [f, g, htc, htb, not_le.2 h1, h2, ↓reduceIte]
        field_simp [hca0, hcb0]; ring
      · by_cases htd : t ≤ d
        · have h1 : a < a + ((d - a) / (d - b)) * (t - b) := by
            have := mul_pos h2pos' (sub_pos.2 (not_le.1 htb)); linarith
          have h2 : a + ((d - a) / (d - b)) * (t - b) ≤ d := by
            have : ((d - a) / (d - b)) * (t - b) ≤ ((d - a) / (d - b)) * (d - b) :=
              mul_le_mul_of_nonneg_left (sub_le_sub_right htd b) h2pos'.le
            rw [div_mul_cancel₀ _ hbd0] at this; linarith
          have h1c : c < a + ((d - a) / (d - b)) * (t - b) := hca.trans h1
          simp only [f, g, htc, htb, htd, not_le.2 h1c, not_le.2 h1, h2, ↓reduceIte]
          field_simp [had0, hbd0]; ring
        · have hta : ¬t ≤ a := fun h ↦ htd (h.trans had.le)
          simp [f, g, htc, htb, htd, hta]
  { toEquiv := ⟨f, g, hfg, hgf⟩
    continuous_toFun := hcf
    continuous_invFun := hcg }

/-- `ℚ` is strongly locally homogeneous. -/
theorem rat_slh : StronglyLocallyHomogeneousSpace ℚ := by
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo x hxW
  obtain ⟨r, hr0_r, hrε⟩ := exists_rat_btwn hε
  have hr0 : (0 : ℚ) < r := Rat.cast_pos.1 hr0_r
  refine ⟨Ioo (x - r) (x + r), isOpen_Ioo, ⟨by linarith, by linarith⟩, ?_, fun a ha b hb ↦ ?_⟩
  · intro z hz
    apply hball
    rw [Metric.mem_ball, Rat.dist_eq, abs_lt]
    have h1 : ((x - r : ℚ) : ℝ) < (z : ℝ) := Rat.cast_lt.2 hz.1
    have h2 : (z : ℝ) < ((x + r : ℚ) : ℝ) := Rat.cast_lt.2 hz.2
    push_cast at h1 h2
    exact ⟨by linarith, by linarith⟩
  · refine ⟨ratBumpHomeo ha.1 ha.2 hb.1 hb.2, ?_, fun z hz ↦ ?_⟩
    · change (if a ≤ x - r then a
        else if a ≤ a then (x - r) + ((b - (x - r)) / (a - (x - r))) * (a - (x - r))
        else _) = b
      have hca : x - r < a := ha.1
      have hca0 : a - (x - r) ≠ 0 := (sub_pos.2 hca).ne'
      simp only [not_le.2 hca, le_rfl, ↓reduceIte]
      field_simp [hca0]; ring
    · rw [mem_Ioo, not_and_or] at hz
      change (if z ≤ x - r then z
        else if z ≤ a then (x - r) + ((b - (x - r)) / (a - (x - r))) * (z - (x - r))
        else if z ≤ x + r then b + (((x + r) - b) / ((x + r) - a)) * (z - a)
        else z) = z
      rcases hz with hzc | hzd
      · simp [not_lt.1 hzc]
      · have hzc' : ¬z ≤ x - r := fun h ↦ hzd (lt_of_le_of_lt h (ha.1.trans ha.2))
        have hza' : ¬z ≤ a := fun h ↦ hzd (lt_of_le_of_lt h ha.2)
        by_cases hzd_eq : z = x + r
        · subst hzd_eq
          have had0 : (x + r) - a ≠ 0 := (sub_pos.2 ha.2).ne'
          simp only [hzc', hza', le_rfl, ↓reduceIte]
          field_simp [had0]; ring
        · have hzd' : ¬z ≤ x + r := not_le.2 (lt_of_le_of_ne (not_lt.1 hzd) (Ne.symm hzd_eq))
          simp [hzc', hza', hzd']

/-- `ℚ` does not have a torsion homeomorphism group (`x ↦ x + 1`). -/
theorem rat_not_torsion : ¬TorsionHomeomorphismGroup ℚ := by
  intro htor
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out (Homeomorph.addRight (1 : ℚ))
  have hpow : ∀ m : ℕ, ((Homeomorph.addRight (1 : ℚ) : ℚ → ℚ)^[m] 0) = (m : ℚ) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      change ((Homeomorph.addRight (1 : ℚ) : ℚ → ℚ)^[m] 0) + 1 = _
      rw [ih]; push_cast; rfl
  have h0 : (n : ℚ) = 0 := (hpow n).symm.trans (congrFun hiter (0 : ℚ))
  have : (0 : ℚ) < (n : ℚ) := Nat.cast_pos.2 hn
  linarith

/-- Helper: swap two disjoint open irrational-radius balls in `ℚ`. -/
private def ratSwapClopenBalls (q c : ℚ) (δ : ℝ) (hirr : Irrational δ)
    (hdisj : 2 * δ < |(c : ℝ) - (q : ℝ)|) : ℚ ≃ₜ ℚ :=
  let f : ℚ → ℚ := fun x ↦
    if |(x : ℝ) - (q : ℝ)| < δ then x + (c - q)
    else if |(x : ℝ) - (c : ℝ)| < δ then x + (q - c)
    else x
  have hclopen : ∀ (a : ℚ), IsClopen {x : ℚ | |(x : ℝ) - (a : ℝ)| < δ} := fun a ↦ by
    have hcont : Continuous (fun x : ℚ ↦ |(x : ℝ) - (a : ℝ)|) :=
      continuous_abs.comp (continuous_ratCast_real.sub continuous_const)
    refine ⟨?_, isOpen_lt hcont continuous_const⟩
    have heq : {x : ℚ | |(x : ℝ) - (a : ℝ)| < δ} = {x : ℚ | |(x : ℝ) - (a : ℝ)| ≤ δ} := by
      ext x
      simp only [mem_ofPred_eq]
      refine ⟨le_of_lt, fun hle ↦ lt_of_le_of_ne hle fun heq ↦ ?_⟩
      exact hirr ⟨|x - a|, by
        have h1 : ((|x - a| : ℚ) : ℝ) = |(x : ℝ) - (a : ℝ)| := by rw [Rat.cast_abs, Rat.cast_sub]
        exact h1.trans heq⟩
    rw [heq]
    exact isClosed_le hcont continuous_const
  have hf_inv : Involutive f := fun x ↦ by
    by_cases h1 : |(x : ℝ) - (q : ℝ)| < δ
    · have h2 : ¬|((x + (c - q) : ℚ) : ℝ) - (q : ℝ)| < δ := by
        push_cast
        intro hlt
        have htri : |(c : ℝ) - (q : ℝ)| ≤
            |(x : ℝ) + ((c : ℝ) - (q : ℝ)) - (q : ℝ)| + |(x : ℝ) - (q : ℝ)| := by
          convert abs_sub ((x : ℝ) + ((c : ℝ) - (q : ℝ)) - (q : ℝ)) ((x : ℝ) - (q : ℝ)) using 2
          ring
        linarith
      have h3 : |((x + (c - q) : ℚ) : ℝ) - (c : ℝ)| < δ := by
        push_cast
        have : (x : ℝ) + ((c : ℝ) - (q : ℝ)) - (c : ℝ) = (x : ℝ) - (q : ℝ) := by ring
        rwa [this]
      simp only [f, h1, h2, h3, ↓reduceIte]
      ring
    · by_cases h2 : |(x : ℝ) - (c : ℝ)| < δ
      · have h3 : |((x + (q - c) : ℚ) : ℝ) - (q : ℝ)| < δ := by
          push_cast
          have : (x : ℝ) + ((q : ℝ) - (c : ℝ)) - (q : ℝ) = (x : ℝ) - (c : ℝ) := by ring
          rwa [this]
        simp only [f, h1, h2, h3, ↓reduceIte]
        ring
      · simp only [f, h1, h2, ↓reduceIte]
  have hf_cont : Continuous f := by
    refine Continuous.if (fun x hx ↦ False.elim (by
      rw [(hclopen q).frontier_eq] at hx; exact hx)) (continuous_id.add continuous_const) ?_
    exact Continuous.if (fun x hx ↦ False.elim (by
      rw [(hclopen c).frontier_eq] at hx; exact hx))
      (continuous_id.add continuous_const) continuous_id
  { toEquiv := hf_inv.toPerm f
    continuous_toFun := hf_cont
    continuous_invFun := hf_cont }

private lemma ratSwapClopenBalls_apply_center (q c : ℚ) (δ : ℝ) (hδ : 0 < δ)
    (hirr : Irrational δ) (hdisj : 2 * δ < |(c : ℝ) - (q : ℝ)|) :
    ratSwapClopenBalls q c δ hirr hdisj q = c := by
  change (if |(q : ℝ) - (q : ℝ)| < δ then q + (c - q) else _) = c
  rw [sub_self, abs_zero, ite_eq_left_iff.2 fun h ↦ absurd hδ h]
  ring

private lemma ratSwapClopenBalls_apply_outside (q c : ℚ) (δ : ℝ)
    (hirr : Irrational δ) (hdisj : 2 * δ < |(c : ℝ) - (q : ℝ)|) (x : ℚ)
    (h1 : ¬|(x : ℝ) - (q : ℝ)| < δ) (h2 : ¬|(x : ℝ) - (c : ℝ)| < δ) :
    ratSwapClopenBalls q c δ hirr hdisj x = x := by
  change (if |(x : ℝ) - (q : ℝ)| < δ then _ else if |(x : ℝ) - (c : ℝ)| < δ then _ else x) = x
  rw [ite_eq_right_iff.2 fun h ↦ absurd h h1, ite_eq_right_iff.2 fun h ↦ absurd h h2]

/-- `ℚ` has an uncountable homeomorphism group
(independent swaps of irrational-endpoint intervals). -/
theorem rat_not_countableHomeo : ¬CountableHomeomorphismGroup ℚ := by
  intro hcnt
  have := hcnt.out
  let idx (x : ℚ) : ℤ := ⌊(x : ℝ) - Real.sqrt 2 / 2⌋
  have hidx_cont : Continuous idx := by
    rw [continuous_discrete_rng]
    intro k
    have heq : idx ⁻¹' {k} = {x : ℚ |
        (k : ℝ) + Real.sqrt 2 / 2 < (x : ℝ) ∧ (x : ℝ) < (k + 1 : ℝ) + Real.sqrt 2 / 2} := by
      ext x
      simp only [mem_preimage, mem_singleton_iff, mem_ofPred_eq, idx, Int.floor_eq_iff]
      constructor
      · intro ⟨h1, h2⟩
        have hne : (k : ℝ) ≠ (x : ℝ) - Real.sqrt 2 / 2 := fun heq ↦ by
          refine irrational_sqrt_two ⟨2 * (x - k), ?_⟩
          push_cast; linarith
        exact ⟨lt_of_le_of_ne (by linarith) (fun h ↦ hne (by linarith)), by linarith⟩
      · intro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
    rw [heq]
    exact (isOpen_lt continuous_const continuous_ratCast_real).inter
      (isOpen_lt continuous_ratCast_real continuous_const)
  let φ (s : ℕ → Bool) : ℚ ≃ₜ ℚ :=
    let g (x : ℚ) : ℚ :=
      if 0 ≤ idx x ∧ s ((idx x).toNat / 2) = true then
        if (idx x).toNat % 2 = 0 then x + 1 else x - 1
      else x
    have hg_inv : Involutive g := fun x ↦ by
      by_cases h : 0 ≤ idx x ∧ s ((idx x).toNat / 2) = true
      · by_cases hm : (idx x).toNat % 2 = 0
        · have hidx1 : idx (x + 1) = idx x + 1 := by
            dsimp [idx]; push_cast
            have : (x : ℝ) + 1 - Real.sqrt 2 / 2 = ((x : ℝ) - Real.sqrt 2 / 2) + 1 := by ring
            rw [this, Int.floor_add_one]
          have h1 : 0 ≤ idx (x + 1) := by omega
          have hdiv : (idx (x + 1)).toNat / 2 = (idx x).toNat / 2 := by omega
          have hmod : (idx (x + 1)).toNat % 2 ≠ 0 := by omega
          simp only [g, h, hm, h1, hdiv, hmod, and_self, ↓reduceIte]
          ring
        · have hidx1 : idx (x - 1) = idx x - 1 := by
            dsimp [idx]; push_cast
            have : (x : ℝ) - 1 - Real.sqrt 2 / 2 = ((x : ℝ) - Real.sqrt 2 / 2) - 1 := by ring
            rw [this, Int.floor_sub_one]
          have h1 : 0 ≤ idx (x - 1) := by omega
          have hdiv : (idx (x - 1)).toNat / 2 = (idx x).toNat / 2 := by omega
          have hmod : (idx (x - 1)).toNat % 2 = 0 := by omega
          simp only [g, h, hm, h1, hdiv, hmod, and_self, ↓reduceIte]
          ring
      · simp only [g, h, ↓reduceIte]
    have hg_cont : Continuous g := by
      have hopen : ∀ k : ℤ, IsOpen (idx ⁻¹' {k}) := fun k ↦ (isOpen_discrete {k}).preimage hidx_cont
      rw [continuous_iff_continuousAt]
      intro x
      have hnhd : idx ⁻¹' {idx x} ∈ 𝓝 x := (hopen (idx x)).mem_nhds rfl
      have heq : g =ᶠ[𝓝 x] fun y ↦
          if 0 ≤ idx x ∧ s ((idx x).toNat / 2) = true then
            if (idx x).toNat % 2 = 0 then y + 1 else y - 1
          else y := by
        filter_upwards [hnhd] with y hy
        have hy' : idx y = idx x := hy
        simp [g, hy']
      exact ContinuousAt.congr (by split_ifs <;> fun_prop) heq.symm
    { toEquiv := hg_inv.toPerm g
      continuous_toFun := hg_cont
      continuous_invFun := hg_cont }
  have hφ : Injective φ := fun s₁ s₂ hs ↦ by
    funext n
    have hidxn : idx ((2 * n + 1 : ℕ) : ℚ) = (2 * n : ℤ) := by
      dsimp [idx]; push_cast
      rw [Int.floor_eq_iff]
      have hsq1 : (1 : ℝ) < Real.sqrt 2 := by
        have := Real.lt_sqrt_of_sq_lt (show (1 : ℝ) ^ 2 < 2 by norm_num); simpa using this
      have hsq2 : Real.sqrt 2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
      have hcast : (((2 * n + 1 : ℕ) : ℚ) : ℝ) = (2 * n : ℝ) + 1 := by push_cast; ring
      have hcast2 : (((2 * n : ℤ) : ℝ)) = (2 * n : ℝ) := by push_cast; ring
      constructor <;> linarith
    have hpt := congrArg (fun k : ℚ ≃ₜ ℚ ↦ k ((2 * n + 1 : ℕ) : ℚ)) hs
    change (if 0 ≤ idx _ ∧ s₁ ((idx _).toNat / 2) = true then _ else _) =
      (if 0 ≤ idx _ ∧ s₂ ((idx _).toNat / 2) = true then _ else _) at hpt
    rw [hidxn] at hpt
    have hge0 : (0 : ℤ) ≤ (2 * n : ℤ) := by omega
    have hdiv : (2 * n : ℤ).toNat / 2 = n := by omega
    have hmod : (2 * n : ℤ).toNat % 2 = 0 := by omega
    simp only [hge0, hdiv, hmod, true_and, ↓reduceIte] at hpt
    cases h1 : s₁ n <;> cases h2 : s₂ n
    · rfl
    · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hpt; linarith
    · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hpt; linarith
    · rfl
  have : Countable (ℕ → Bool) := hφ.countable
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  have hnn := congrFun hn n
  cases hb : g n n <;> simp [hb] at hnn

/-- Helper: properties of `ratBumpHomeo` on `(-r, r)` sending `0 ↦ q`. -/
private lemma ratBump_maps_Ioo {r q : ℚ} (hq0 : 0 < q) (hqr : q < r) (hr0 : 0 < r)
    (hneg : -r < 0) (hnegq : -r < q) :
    let g := ratBumpHomeo (c := -r) (d := r) (a := 0) (b := q) hneg hr0 hnegq hqr
    g 0 = q ∧ (∀ x ∈ Ioo (-r) r, g x ∈ Ioo (-r) r) ∧ (∀ x ∉ Ioo (-r) r, g x = x) := by
  intro g
  refine ⟨?_, fun x hxI ↦ ?_, fun x hxI ↦ ?_⟩
  · change (if (0 : ℚ) ≤ -r then 0
      else if (0 : ℚ) ≤ 0 then -r + ((q - -r) / (0 - -r)) * (0 - -r) else _) = q
    have h1 : ¬(0 : ℚ) ≤ -r := by linarith
    have hr0' : (0 : ℚ) - -r ≠ 0 := by linarith
    simp only [h1, le_rfl, ↓reduceIte]
    field_simp [hr0']; ring
  · change (if x ≤ -r then x
      else if x ≤ 0 then -r + ((q - -r) / (0 - -r)) * (x - -r)
      else if x ≤ r then q + ((r - q) / (r - 0)) * (x - 0) else x) ∈ Ioo (-r) r
    have h1 : ¬x ≤ -r := not_le.2 hxI.1
    have h2 : x ≤ r := hxI.2.le
    by_cases hx0 : x ≤ 0
    · simp only [h1, hx0, ↓reduceIte, mem_Ioo]
      have hpos : 0 < (q - -r) / (0 - -r) := div_pos (by linarith) (by linarith)
      constructor
      · have := mul_pos hpos (sub_pos.2 hxI.1); linarith
      · have : ((q - -r) / (0 - -r)) * (x - -r) ≤ ((q - -r) / (0 - -r)) * (0 - -r) :=
          mul_le_mul_of_nonneg_left (by linarith) hpos.le
        have hr0' : (0 : ℚ) - -r ≠ 0 := by linarith
        rw [div_mul_cancel₀ _ hr0'] at this
        linarith
    · simp only [h1, hx0, h2, ↓reduceIte, mem_Ioo]
      have hpos : 0 < (r - q) / (r - 0) := div_pos (by linarith) (by linarith)
      constructor
      · have := mul_pos hpos (sub_pos.2 (not_le.1 hx0)); linarith
      · have : ((r - q) / (r - 0)) * (x - 0) < ((r - q) / (r - 0)) * (r - 0) :=
          mul_lt_mul_of_pos_left (by linarith [hxI.2]) hpos
        have hr0' : r - 0 ≠ 0 := by linarith
        rw [div_mul_cancel₀ _ hr0'] at this
        linarith
  · rw [mem_Ioo, not_and_or] at hxI
    change (if x ≤ -r then x
      else if x ≤ 0 then -r + ((q - -r) / (0 - -r)) * (x - -r)
      else if x ≤ r then q + ((r - q) / (r - 0)) * (x - 0) else x) = x
    rcases hxI with hle | hge
    · simp [not_lt.1 hle]
    · have h1 : ¬x ≤ -r := fun h ↦ hge (by linarith)
      have h2 : ¬x ≤ 0 := fun h ↦ hge (by linarith)
      by_cases hxr : x = r
      · subst hxr
        have hr0' : x - 0 ≠ 0 := by linarith
        simp only [h1, h2, le_rfl, ↓reduceIte]
        field_simp [hr0']; ring
      · have h3 : ¬x ≤ r := not_le.2 (lt_of_le_of_ne (not_lt.1 hge) (Ne.symm hxr))
        simp [h1, h2, h3]

/-- Helper: given a compact subset `K ⊆ ℚ` and `r > 0`, construct two autohomeomorphisms `g, f`
of `ℚ` such that `g` is supported in `(-r, r)`, `f` fixes `K`, and `2 ≤ f (g 0)`. -/
private lemma exists_rat_bump_and_swap {K : Set ℚ} (hKcmp : IsCompact K) {r : ℚ} (hr0 : 0 < r) :
    ∃ (g f : ℚ ≃ₜ ℚ),
      (∀ x ∈ Ioo (-r) r, g x ∈ Ioo (-r) r) ∧
      (∀ x ∉ Ioo (-r) r, g x = x) ∧
      (∀ x ∈ K, f x = x) ∧
      (2 : ℚ) ≤ f (g 0) := by
  have hex_q : ∃ q : ℚ, q ∈ Ioo (0 : ℚ) r ∧ q ∉ K := by
    by_contra hall
    push Not at hall
    have hsub_int : Ioo (0 : ℚ) r ⊆ interior K :=
      interior_maximal (fun q hq ↦ hall q hq) isOpen_Ioo
    rw [Rat.interior_compact_eq_empty hKcmp] at hsub_int
    exact hsub_int (show r / 2 ∈ Ioo (0 : ℚ) r by constructor <;> linarith)
  obtain ⟨q, ⟨hq0, hqr⟩, hqK⟩ := hex_q
  obtain ⟨M₀, hM₀⟩ := hKcmp.isBounded.subset_closedBall (0 : ℚ)
  obtain ⟨M, hMgt⟩ := exists_nat_gt (max (max M₀ 2) ((r : ℝ) + 1))
  have hKM : ∀ x ∈ K, |(x : ℝ)| ≤ (M : ℝ) := fun x hx ↦ by
    have hm := hM₀ hx
    rw [Metric.mem_closedBall, Rat.dist_eq, Rat.cast_zero, sub_zero] at hm
    exact hm.trans (le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hMgt.le)
  obtain ⟨δ₀, hδ₀pos, hδ₀sub⟩ := Metric.isOpen_iff.1 hKcmp.isClosed.isOpen_compl q hqK
  obtain ⟨m, hmgt⟩ := exists_nat_gt (Real.sqrt 2 / min δ₀ (1 / 2))
  have hmpos : (0 : ℝ) < (m : ℝ) := by
    have : 0 < Real.sqrt 2 / min δ₀ (1 / 2) :=
      div_pos (Real.sqrt_pos.2 (by norm_num)) (lt_min hδ₀pos (by norm_num))
    linarith
  let δ : ℝ := Real.sqrt 2 / (m : ℝ)
  have hδpos : 0 < δ := div_pos (Real.sqrt_pos.2 (by norm_num)) hmpos
  have hδlt : δ < min δ₀ (1 / 2) := by
    have hminpos : 0 < min δ₀ (1 / 2) := lt_min hδ₀pos (by norm_num)
    rw [div_lt_iff₀ hmpos]
    linarith [(div_lt_iff₀ hminpos).1 hmgt]
  have hirr : Irrational δ := by
    rintro ⟨a, ha⟩
    apply irrational_sqrt_two
    refine ⟨a * (m : ℚ), ?_⟩
    push_cast
    have h1 : (a : ℝ) * (m : ℝ) = δ * (m : ℝ) := by rw [ha]
    rw [h1]
    exact div_mul_cancel₀ _ hmpos.ne'
  let c : ℚ := (M : ℚ) + 2
  have hdisj : 2 * δ < |(c : ℝ) - (q : ℝ)| := by
    have hqM : (q : ℝ) < (M : ℝ) := by
      have h1 : (q : ℝ) < (r : ℝ) := Rat.cast_lt.2 hqr
      have h2 : (r : ℝ) + 1 < (M : ℝ) := lt_of_le_of_lt (le_max_right _ _) hMgt
      linarith
    have hc_gt : (c : ℝ) - (q : ℝ) > 2 := by
      have : (c : ℝ) = (M : ℝ) + 2 := by dsimp [c]; push_cast; rfl
      linarith
    have habs : |(c : ℝ) - (q : ℝ)| = (c : ℝ) - (q : ℝ) := abs_of_pos (by linarith)
    have hδhalf : δ < 1 / 2 := lt_of_lt_of_le hδlt (min_le_right _ _)
    linarith
  have hneg : -r < 0 := by linarith
  have hnegq : -r < q := by linarith
  obtain ⟨hg0, hg_maps, hg_fix⟩ := ratBump_maps_Ioo hq0 hqr hr0 hneg hnegq
  refine ⟨ratBumpHomeo (c := -r) (d := r) (a := 0) (b := q) hneg hr0 hnegq hqr,
    ratSwapClopenBalls q c δ hirr hdisj, hg_maps, hg_fix, fun x hxK' ↦ ?_, ?_⟩
  · have hnot1 : ¬|(x : ℝ) - (q : ℝ)| < δ := fun hlt ↦ by
      have hlt0 : |(x : ℝ) - (q : ℝ)| < δ₀ := lt_of_lt_of_le (lt_trans hlt hδlt) (min_le_left _ _)
      have : x ∉ K := hδ₀sub (by simpa [Metric.mem_ball, Rat.dist_eq] using hlt0)
      exact this hxK'
    have hnot2 : ¬|(x : ℝ) - (c : ℝ)| < δ := fun hlt ↦ by
      have hleM : |(x : ℝ)| ≤ (M : ℝ) := hKM x hxK'
      have hδhalf : δ < 1 / 2 := lt_of_lt_of_le hδlt (min_le_right _ _)
      have hcx : (c : ℝ) - (x : ℝ) ≥ 2 := by
        have h1 : (x : ℝ) ≤ (M : ℝ) := (le_abs_self _).trans hleM
        have h2 : (c : ℝ) = (M : ℝ) + 2 := by dsimp [c]; push_cast; rfl
        linarith
      have habs : |(x : ℝ) - (c : ℝ)| ≥ 2 := by
        rw [abs_sub_comm, abs_of_pos (by linarith)]; linarith
      linarith
    exact ratSwapClopenBalls_apply_outside q c δ hirr hdisj x hnot1 hnot2
  · rw [hg0, ratSwapClopenBalls_apply_center q c δ hδpos hirr hdisj]
    change (2 : ℚ) ≤ (M : ℚ) + 2
    linarith [Nat.cast_nonneg (α := ℚ) M]

/-- Composition is discontinuous in `Homeo_{co}(ℚ)` (Arens's counterexample via
`Rat.interior_compact_eq_empty`). -/
theorem rat_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup ℚ := by
  intro hco
  let : TopologicalSpace (ℚ ≃ₜ ℚ) := compactOpenHomeoTopology ℚ
  let U₀ : Set ℚ := Ioo (-1 : ℚ) 1
  let W : Set (ℚ ≃ₜ ℚ) := Homeomorph.toContinuousMap ⁻¹' {f : C(ℚ, ℚ) | MapsTo f {(0 : ℚ)} U₀}
  have hWo : IsOpen W :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton isOpen_Ioo).preimage
      continuous_induced_dom
  have hreflW : (Homeomorph.refl ℚ, Homeomorph.refl ℚ) ∈
      (fun p : (ℚ ≃ₜ ℚ) × (ℚ ≃ₜ ℚ) ↦ p.1.trans p.2) ⁻¹' W := by simp [W, MapsTo, U₀]
  have hcomp_open : IsOpen ((fun p : (ℚ ≃ₜ ℚ) × (ℚ ≃ₜ ℚ) ↦ p.1.trans p.2) ⁻¹' W) :=
    hWo.preimage hco.continuous_comp
  rw [isOpen_prod_iff] at hcomp_open
  obtain ⟨A, B, hAo, hBo, hreflA, hreflB, hAB⟩ := hcomp_open _ _ hreflW
  let A' := A ∩ B
  have hA'o : IsOpen A' := hAo.inter hBo
  have hreflA' : Homeomorph.refl ℚ ∈ A' := ⟨hreflA, hreflB⟩
  rw [isOpen_induced_iff] at hA'o
  obtain ⟨V, hVo, hVA'⟩ := hA'o
  have hreflV : (Homeomorph.refl ℚ).toContinuousMap ∈ V := by rw [← hVA'] at hreflA'; exact hreflA'
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set ℚ) (U : Set ℚ) ↦ {f : C(ℚ, ℚ) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  have hKU : ∀ s : S, ∃ K U : Set ℚ,
      IsCompact K ∧ IsOpen U ∧ s.val = {f : C(ℚ, ℚ) | MapsTo f K U} :=
    fun s ↦ by obtain ⟨K, hK, U, hU, hse⟩ := hSsub s.property; exact ⟨K, U, hK, hU, hse.symm⟩
  choose Kf Uf hKf hUf hs_eq using hKU
  have : Finite S := hSfin.to_subtype
  let K : Set ℚ := ⋃ s : S, Kf s
  have hKcmp : IsCompact K := isCompact_iUnion hKf
  classical
  let G : Set ℚ := ⋂ s : S, if (0 : ℚ) ∈ Kf s then Uf s else (Kf s)ᶜ
  have hGo : IsOpen G := isOpen_iInter_of_finite fun s ↦ by
    by_cases h0 : (0 : ℚ) ∈ Kf s
    · simp only [h0, ↓reduceIte]; exact hUf s
    · simp only [h0, ↓reduceIte]; exact (hKf s).isClosed.isOpen_compl
  have h0G : (0 : ℚ) ∈ G := by
    refine mem_iInter.2 fun s ↦ ?_
    by_cases h0 : (0 : ℚ) ∈ Kf s
    · simp only [h0, ↓reduceIte]
      have hid := hreflS s.val s.property
      change (Homeomorph.refl _).toContinuousMap ∈ s.val at hid
      rw [hs_eq s] at hid
      exact hid h0
    · simp only [h0, ↓reduceIte]; exact h0
  obtain ⟨ε, hε, hεG⟩ := Metric.isOpen_iff.1 hGo 0 h0G
  obtain ⟨r, hr0_r, hrε⟩ := exists_rat_btwn hε
  have hr0 : (0 : ℚ) < r := Rat.cast_pos.1 hr0_r
  obtain ⟨g, f, hg_maps, hg_fix, hfx_eq, hfg0⟩ := exists_rat_bump_and_swap hKcmp hr0
  have hIooG : ∀ z ∈ Ioo (-r) r, z ∈ G := fun z hz ↦ hεG (by
    rw [Metric.mem_ball, Rat.dist_eq, Rat.cast_zero, sub_zero, abs_lt]
    have h1 : ((-r : ℚ) : ℝ) < (z : ℝ) := Rat.cast_lt.2 hz.1
    have h2 : (z : ℝ) < (r : ℝ) := Rat.cast_lt.2 hz.2
    push_cast at h1 h2
    exact ⟨by linarith, by linarith⟩)
  have hgS : g.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    let si : S := ⟨s, hs⟩
    change g.toContinuousMap ∈ si.val
    rw [hs_eq si]
    intro x hxK
    by_cases hxI : x ∈ Ioo (-r) r
    · have h0in : (0 : ℚ) ∈ Kf si := by
        by_contra h0not
        have hmem := mem_iInter.1 (hIooG x hxI) si
        simp only [h0not, ↓reduceIte] at hmem
        exact hmem hxK
      have hmem := mem_iInter.1 (hIooG (g x) (hg_maps x hxI)) si
      simp only [h0in, ↓reduceIte] at hmem
      exact hmem
    · change g x ∈ Uf si
      rw [hg_fix x hxI]
      have hid := hreflS s hs
      change (Homeomorph.refl _).toContinuousMap ∈ si.val at hid
      rw [hs_eq si] at hid
      exact hid hxK
  have hfS : f.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    let si : S := ⟨s, hs⟩
    change f.toContinuousMap ∈ si.val
    rw [hs_eq si]
    intro x hxK
    change f x ∈ Uf si
    rw [hfx_eq x (mem_iUnion.2 ⟨si, hxK⟩)]
    have hid := hreflS s hs
    change (Homeomorph.refl _).toContinuousMap ∈ si.val at hid
    rw [hs_eq si] at hid
    exact hid hxK
  have hgA' : g ∈ A' := by rw [← hVA']; exact hSV hgS
  have hfA' : f ∈ A' := by rw [← hVA']; exact hSV hfS
  have hgfW : g.trans f ∈ W := hAB (mk_mem_prod hgA'.1 hfA'.2)
  have hfg0_mem : f (g 0) ∈ U₀ := hgfW (mem_singleton _)
  linarith [hfg0_mem.2]

/-! ### 4. Two-sphere (`S²`), Real projective plane (`ℝP²`), and Dyadic solenoid -/

/-- `S²` is strongly 2-homogeneous (via `OnePoint (ℝ × ℝ) ≃ₜ S²` and rotations/translations). -/
theorem sphere_stronglyTwoHomogeneous :
    StronglyTwoHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  obtain ⟨e⟩ := TopologyByExample.Sphere.nonempty_onePoint_plane_homeomorph
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  let z₀ : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 := e OnePoint.infty
  obtain ⟨r₁, hr₁⟩ := TopologyByExample.PolishSpaces.sphere_homogeneous.out x₁ z₀
  obtain ⟨r₂, hr₂⟩ := TopologyByExample.PolishSpaces.sphere_homogeneous.out z₀ y₁
  have hne₁ : e.symm (r₁ x₂) ≠ OnePoint.infty := fun heq ↦ by
    have : r₁ x₂ = z₀ := by rw [← e.apply_symm_apply (r₁ x₂), heq]
    exact hx (r₁.injective (hr₁.trans this.symm))
  have hne₂ : e.symm (r₂.symm y₂) ≠ OnePoint.infty := fun heq ↦ by
    have : r₂.symm y₂ = z₀ := by rw [← e.apply_symm_apply (r₂.symm y₂), heq]
    have hy2 : y₂ = y₁ := by rw [← r₂.apply_symm_apply y₂, this, hr₂]
    exact hy hy2.symm
  obtain ⟨u, hu⟩ := OnePoint.ne_infty_iff_exists.1 hne₁
  obtain ⟨v, hv⟩ := OnePoint.ne_infty_iff_exists.1 hne₂
  let t : OnePoint (ℝ × ℝ) ≃ₜ OnePoint (ℝ × ℝ) := onePointHomeoLift (Homeomorph.addRight (v - u))
  refine ⟨((r₁.trans e.symm).trans t).trans (e.trans r₂), ?_, ?_⟩
  · change r₂ (e (t (e.symm (r₁ x₁)))) = y₁
    rw [hr₁, e.symm_apply_apply]
    exact hr₂
  · change r₂ (e (t (e.symm (r₁ x₂)))) = y₂
    rw [← hu]
    have htu : t (OnePoint.some u) = OnePoint.some v := by
      change OnePoint.some (u + (v - u)) = OnePoint.some v
      congr 1; exact add_sub_cancel u v
    rw [htu, hv, e.apply_symm_apply, r₂.apply_symm_apply]

/-- `S²` does not have a torsion homeomorphism group. -/
theorem sphere_not_torsion :
    ¬TorsionHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  obtain ⟨e⟩ := TopologyByExample.Sphere.nonempty_onePoint_plane_homeomorph
  intro htor
  let step : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) := Homeomorph.addRight ((1 : ℝ), (0 : ℝ))
  let h := (e.symm.trans (onePointHomeoLift step)).trans e
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hpow : ∀ m : ℕ, (h : _ → _)^[m] (e (OnePoint.some ((0 : ℝ), (0 : ℝ)))) =
      e (OnePoint.some ((m : ℝ), (0 : ℝ))) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih]
      change e (onePointHomeoLift step (e.symm (e (OnePoint.some ((m : ℝ), (0 : ℝ)))))) =
        e (OnePoint.some (((m + 1 : ℕ) : ℝ), (0 : ℝ)))
      rw [e.symm_apply_apply]
      change e (OnePoint.some (((m : ℝ) + 1), ((0 : ℝ) + 0))) =
        e (OnePoint.some (((m + 1 : ℕ) : ℝ), (0 : ℝ)))
      simp [Nat.cast_add]
  have h0 := (hpow n).symm.trans (congrFun hiter (e (OnePoint.some ((0 : ℝ), (0 : ℝ)))))
  have h1 : (n : ℝ) = 0 := congrArg Prod.fst (OnePoint.coe_injective (e.injective h0))
  have : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.2 hn
  linarith

/-- `S²` fails the homeomorphism fixed-point property (antipodal map `x ↦ -x`). -/
theorem sphere_not_hfpp :
    ¬HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  intro h
  let antip : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ≃ₜ
      Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 :=
    { toEquiv :=
        { toFun := fun x ↦ ⟨-x.val, by simp⟩
          invFun := fun x ↦ ⟨-x.val, by simp⟩
          left_inv := fun x ↦ Subtype.ext (neg_neg x.val)
          right_inv := fun x ↦ Subtype.ext (neg_neg x.val) }
      continuous_toFun := (continuous_subtypeVal.neg).subtype_mk fun x ↦ by simp
      continuous_invFun := (continuous_subtypeVal.neg).subtype_mk fun x ↦ by simp }
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out antip
  have hx0 : x.val = 0 := by
    have h1 : -x.val = x.val := congrArg Subtype.val hx
    have h2 : (2 : ℝ) • x.val = 0 := by rw [two_smul]; exact add_eq_zero_iff_neg_eq.2 h1
    exact (smul_eq_zero.1 h2).resolve_left (by norm_num)
  have hnorm : ‖x.val‖ = 1 := mem_sphere_zero_iff_norm.1 x.property
  rw [hx0, norm_zero] at hnorm
  norm_num at hnorm

/-- Descend a continuous linear equivalence `L : E ≃L[ℝ] E` to an autohomeomorphism of `ℙ ℝ E`. -/
def projHomeoOfCLE {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (L : E ≃L[ℝ] E) : ℙ ℝ E ≃ₜ ℙ ℝ E where
  toEquiv :=
    { toFun := Projectivization.map L.toLinearMap L.injective
      invFun := Projectivization.map L.symm.toLinearMap L.symm.injective
      left_inv := fun p ↦ by
        induction p using Projectivization.ind with
        | h v hv => simp [Projectivization.map_mk]
      right_inv := fun p ↦ by
        induction p using Projectivization.ind with
        | h v hv => simp [Projectivization.map_mk] }
  continuous_toFun :=
    continuous_quot_lift _ (continuous_quot_mk.comp
      ((L.continuous.comp continuous_subtypeVal).subtype_mk fun v ↦
        (map_ne_zero_iff L.toLinearMap L.injective).2 v.property))
  continuous_invFun :=
    continuous_quot_lift _ (continuous_quot_mk.comp
      ((L.symm.continuous.comp continuous_subtypeVal).subtype_mk fun v ↦
        (map_ne_zero_iff L.symm.toLinearMap L.symm.injective).2 v.property))

/-- `RealProjectivePlane` does not have a torsion homeomorphism group (`diag(2, 1, 1)`). -/
theorem realProjectivePlane_not_torsion : ¬TorsionHomeomorphismGroup RealProjectivePlane := by
  intro htor
  let E := EuclideanSpace ℝ (Fin 3)
  let scale : E ≃L[ℝ] E :=
    LinearEquiv.toContinuousLinearEquiv
      { toFun := fun v ↦ WithLp.toLp 2 fun i ↦ if i = 0 then 2 * v 0 else v i
        invFun := fun v ↦ WithLp.toLp 2 fun i ↦ if i = 0 then v 0 / 2 else v i
        map_add' := fun u v ↦ by
          ext i; by_cases hi : i = 0
          · subst hi; change 2 * (u 0 + v 0) = 2 * u 0 + 2 * v 0; ring
          · change (if i = 0 then 2 * (u 0 + v 0) else u i + v i) =
              (if i = 0 then 2 * u 0 else u i) + (if i = 0 then 2 * v 0 else v i)
            simp [hi]
        map_smul' := fun c v ↦ by
          ext i; by_cases hi : i = 0
          · subst hi; change 2 * (c * v 0) = c * (2 * v 0); ring
          · change (if i = 0 then 2 * (c * v 0) else c * v i) =
              c * (if i = 0 then 2 * v 0 else v i)
            simp [hi]
        left_inv := fun v ↦ by ext i; by_cases hi : i = 0 <;> simp [hi]
        right_inv := fun v ↦ by
          ext i; by_cases hi : i = 0
          · subst hi; simp; ring
          · simp [hi] }
  let h : RealProjectivePlane ≃ₜ RealProjectivePlane := projHomeoOfCLE scale
  let vec (a : ℝ) : E := WithLp.toLp 2 fun i ↦ if i = 0 then a else if i = 1 then 1 else 0
  have hvec_ne : ∀ a : ℝ, vec a ≠ 0 := fun a h0 ↦ by
    have := congrArg (fun v : E ↦ v 1) h0
    simp [vec] at this
  let p₀ : RealProjectivePlane := Projectivization.mk ℝ (vec 1) (hvec_ne 1)
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hpow : ∀ m : ℕ, (h : RealProjectivePlane → RealProjectivePlane)^[m] p₀ =
      Projectivization.mk ℝ (vec (2 ^ m)) (hvec_ne (2 ^ m)) := by
    intro m
    induction m with
    | zero => simp [p₀]
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih]
      change Projectivization.map scale.toLinearMap scale.injective
        (Projectivization.mk ℝ (vec (2 ^ m)) (hvec_ne (2 ^ m))) = _
      rw [Projectivization.map_mk]
      congr 1
      ext i
      fin_cases i
      · simp [scale, vec, pow_succ]; ring
      · simp [scale, vec]
      · simp [scale, vec]
  have h0 : Projectivization.mk ℝ (vec (2 ^ n)) (hvec_ne (2 ^ n)) =
      Projectivization.mk ℝ (vec 1) (hvec_ne 1) :=
    (hpow n).symm.trans (congrFun hiter p₀)
  rw [Projectivization.mk_eq_mk_iff] at h0
  obtain ⟨c, hc⟩ := h0
  have hc1 : (c : ℝ) = 1 := by
    have h1 := congrArg (fun v : E ↦ v 1) hc
    change (c : ℝ) * (vec 1 1) = vec (2 ^ n) 1 at h1
    simpa [vec] using h1
  have hc0 : (c : ℝ) * 1 = (2 : ℝ) ^ n := by
    have h1 := congrArg (fun v : E ↦ v 0) hc
    change (c : ℝ) * (vec 1 0) = vec (2 ^ n) 0 at h1
    simpa [vec] using h1
  rw [hc1, mul_one] at hc0
  have h2n : (2 : ℝ) ≤ (2 : ℝ) ^ n := by
    calc (2 : ℝ) = (2 : ℝ) ^ 1 := by norm_num
    _ ≤ (2 : ℝ) ^ n := pow_le_pow_right₀ (by norm_num) hn
  linarith

/-- `DyadicSolenoid.Space` does not have a torsion homeomorphism group (translation by
`(exp(π / 2^n))_{n ∈ ℕ}`). -/
theorem dyadicSolenoid_not_torsion :
    ¬TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space := by
  intro htor
  let g : TopologyByExample.DyadicSolenoid.Space :=
    ⟨fun n ↦ Circle.exp (Real.pi / (2 : ℝ) ^ n), fun n ↦ by
      change Circle.exp (Real.pi / (2 : ℝ) ^ (n + 1)) ^ 2 = Circle.exp (Real.pi / (2 : ℝ) ^ n)
      rw [← Circle.exp_natCast_mul]
      congr 1
      push_cast
      rw [pow_succ]
      have hne : (2 : ℝ) ^ n ≠ 0 := pow_ne_zero n (by norm_num)
      field_simp [hne]⟩
  let step : TopologyByExample.DyadicSolenoid.Space ≃ₜ TopologyByExample.DyadicSolenoid.Space :=
    Homeomorph.mulLeft g
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out step
  have hpow : ∀ m : ℕ, (step : _ → _)^[m] (1 : TopologyByExample.DyadicSolenoid.Space) = g ^ m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, pow_succ']
      rfl
  have hgn : g ^ n = 1 := (hpow n).symm.trans (congrFun hiter 1)
  have hcoord : (g.val n) ^ n = 1 := by
    have h1 := congrArg (fun x : TopologyByExample.DyadicSolenoid.Space ↦ x.val n) hgn
    simpa using h1
  change Circle.exp (Real.pi / (2 : ℝ) ^ n) ^ n = 1 at hcoord
  rw [← Circle.exp_natCast_mul] at hcoord
  have hcexp : Complex.exp (((n : ℝ) * (Real.pi / (2 : ℝ) ^ n) : ℝ) * Complex.I) = 1 := by
    have h1 := congrArg (fun z : Circle ↦ (z : ℂ)) hcoord
    rw [Circle.coe_exp] at h1
    exact h1
  rw [Complex.exp_eq_one_iff] at hcexp
  obtain ⟨k, hk⟩ := hcexp
  have hreal : (n : ℝ) * (Real.pi / (2 : ℝ) ^ n) = (k : ℝ) * (2 * Real.pi) := by
    have h1 : (((n : ℝ) * (Real.pi / (2 : ℝ) ^ n) : ℝ) : ℂ) * Complex.I =
        (((k : ℝ) * (2 * Real.pi) : ℝ) : ℂ) * Complex.I := by
      convert hk using 1; push_cast; ring
    have h2 : (((n : ℝ) * (Real.pi / (2 : ℝ) ^ n) : ℝ) : ℂ) =
        (((k : ℝ) * (2 * Real.pi) : ℝ) : ℂ) := mul_right_cancel₀ Complex.I_ne_zero h1
    exact Complex.ofReal_injective h2
  have h2n : (n : ℝ) < (2 : ℝ) ^ n := by
    have : n < 2 ^ n := Nat.lt_two_pow_self
    exact_mod_cast this
  have hpos : (0 : ℝ) < (n : ℝ) * (Real.pi / (2 : ℝ) ^ n) :=
    mul_pos (Nat.cast_pos.2 hn) (div_pos Real.pi_pos (pow_pos (by norm_num) n))
  have hlt : (n : ℝ) * (Real.pi / (2 : ℝ) ^ n) < 2 * Real.pi := by
    have hlt1 : (n : ℝ) / (2 : ℝ) ^ n < 1 := (div_lt_one (pow_pos (by norm_num) n)).2 h2n
    have hmul : (n : ℝ) * (Real.pi / (2 : ℝ) ^ n) = ((n : ℝ) / (2 : ℝ) ^ n) * Real.pi := by ring
    rw [hmul]
    nlinarith [Real.pi_pos]
  rw [hreal] at hpos hlt
  have hk0 : (0 : ℝ) < (k : ℝ) := by nlinarith [Real.pi_pos]
  have hk1 : (k : ℝ) < 1 := by nlinarith [Real.pi_pos]
  have hkpos : 0 < k := Int.cast_pos.1 hk0
  have hklt1 : k < 1 := Int.cast_lt.1 (by simpa using hk1)
  omega

/-! ### 5. Remaining properties of `[0, 1)` (`half-open-interval`) -/

/-- `t ↦ t^c` as an autohomeomorphism of `[0, 1)` for `c > 0`. -/
def halfOpenIntervalPow (c : ℝ) (hc : 0 < c) : Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1 where
  toEquiv :=
    { toFun := fun t ↦ ⟨t.val ^ c, Real.rpow_nonneg t.property.1 c,
        Real.rpow_lt_one t.property.1 t.property.2 hc⟩
      invFun := fun t ↦ ⟨t.val ^ c⁻¹, Real.rpow_nonneg t.property.1 c⁻¹,
        Real.rpow_lt_one t.property.1 t.property.2 (inv_pos.2 hc)⟩
      left_inv := fun t ↦ Subtype.ext (Real.rpow_rpow_inv t.property.1 hc.ne')
      right_inv := fun t ↦ Subtype.ext (Real.rpow_inv_rpow t.property.1 hc.ne') }
  continuous_toFun :=
    (continuous_subtypeVal.rpow_const fun _ ↦ Or.inr hc.le).subtype_mk _
  continuous_invFun :=
    (continuous_subtypeVal.rpow_const fun _ ↦ Or.inr (inv_pos.2 hc).le).subtype_mk _

theorem halfOpenInterval_not_countableHomeo :
    ¬CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1) := by
  intro hcnt
  have := hcnt.out
  let φ : Set.Ioi (0 : ℝ) → (Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1) :=
    fun c ↦ halfOpenIntervalPow c.val c.property
  have hφ : Injective φ := fun a b hab ↦ Subtype.ext (by
    have hpt := congrArg (fun k : Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1 ↦
      (k ⟨1 / 2, by norm_num, by norm_num⟩).val) hab
    change (1 / 2 : ℝ) ^ a.val = (1 / 2 : ℝ) ^ b.val at hpt
    have hlog := congrArg Real.log hpt
    rw [Real.log_rpow (by norm_num), Real.log_rpow (by norm_num)] at hlog
    have hne : Real.log (1 / 2 : ℝ) ≠ 0 := by
      have : Real.log (1 / 2 : ℝ) < 0 := Real.log_neg (by norm_num) (by norm_num)
      linarith
    exact mul_right_cancel₀ hne hlog)
  have hcnt_pos : Countable (Set.Ioi (0 : ℝ)) := hφ.countable
  have hcnt_real : Countable ℝ := by
    let e : ℝ ≃ Set.Ioi (0 : ℝ) :=
      { toFun := fun x ↦ ⟨Real.exp x, Real.exp_pos x⟩
        invFun := fun y ↦ Real.log y.val
        left_inv := fun x ↦ Real.log_exp x
        right_inv := fun y ↦ Subtype.ext (Real.exp_log y.property) }
    exact Countable.of_equiv _ e.symm
  exact not_countable hcnt_real

theorem halfOpenInterval_not_torsion : ¬TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1) := by
  intro htor
  let h := halfOpenIntervalPow 2 (by norm_num)
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hpow : ∀ m : ℕ, ((h : Set.Ico (0 : ℝ) 1 → Set.Ico (0 : ℝ) 1)^[m]
      ⟨1 / 2, by norm_num, by norm_num⟩).val = (1 / 2 : ℝ) ^ (2 ^ m) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      change (((h : _)^[m] _).val) ^ (2 : ℝ) = _
      rw [ih, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
      norm_cast
  have h0 := congrArg Subtype.val (congrFun hiter ⟨1 / 2, by norm_num, by norm_num⟩)
  rw [hpow n] at h0
  change (1 / 2 : ℝ) ^ (2 ^ n) = (1 / 2 : ℝ) at h0
  have h2n : 2 ≤ 2 ^ n := by
    calc 2 = 2 ^ 1 := by norm_num
    _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  have hlt : (1 / 2 : ℝ) ^ (2 ^ n) < 1 / 2 := by
    calc (1 / 2 : ℝ) ^ (2 ^ n) ≤ (1 / 2 : ℝ) ^ 2 :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) h2n
    _ < 1 / 2 := by norm_num
  linarith

theorem halfOpenInterval_not_abelian : ¬AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1) := by
  intro hab
  let f := halfOpenIntervalPow 2 (by norm_num)
  let gfun : ℝ → ℝ := fun t ↦ if t ≤ 1 / 2 then (3 / 2) * t else 3 / 4 + (1 / 2) * (t - 1 / 2)
  let hfun : ℝ → ℝ := fun t ↦ if t ≤ 3 / 4 then (2 / 3) * t else 1 / 2 + 2 * (t - 3 / 4)
  have hg_mem : ∀ t : Set.Ico (0 : ℝ) 1, gfun t.val ∈ Ico (0 : ℝ) 1 := fun t ↦ by
    by_cases ht : t.val ≤ 1 / 2 <;> simp only [gfun, ht, ↓reduceIte]
    · exact ⟨by linarith [t.property.1], by linarith⟩
    · exact ⟨by linarith, by linarith [t.property.2]⟩
  have hh_mem : ∀ t : Set.Ico (0 : ℝ) 1, hfun t.val ∈ Ico (0 : ℝ) 1 := fun t ↦ by
    by_cases ht : t.val ≤ 3 / 4 <;> simp only [hfun, ht, ↓reduceIte]
    · exact ⟨by linarith [t.property.1], by linarith⟩
    · exact ⟨by linarith, by linarith [t.property.2]⟩
  have hcg : Continuous gfun := by
    refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const ?_
    intro t ht; rw [ht]; ring
  have hch : Continuous hfun := by
    refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const ?_
    intro t ht; rw [ht]; ring
  let g : Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1 :=
    { toEquiv :=
        { toFun := fun t ↦ ⟨gfun t.val, hg_mem t⟩
          invFun := fun t ↦ ⟨hfun t.val, hh_mem t⟩
          left_inv := fun t ↦ Subtype.ext (by
            by_cases ht : t.val ≤ 1 / 2
            · have h1 : (3 / 2 : ℝ) * t.val ≤ 3 / 4 := by linarith
              simp only [gfun, hfun, ht, h1, ↓reduceIte]; ring
            · have h1 : ¬(3 / 4 + (1 / 2) * (t.val - 1 / 2) ≤ 3 / 4) := by linarith
              simp only [gfun, hfun, ht, h1, ↓reduceIte]; ring)
          right_inv := fun t ↦ Subtype.ext (by
            by_cases ht : t.val ≤ 3 / 4
            · have h1 : (2 / 3 : ℝ) * t.val ≤ 1 / 2 := by linarith
              simp only [gfun, hfun, ht, h1, ↓reduceIte]; ring
            · have h1 : ¬(1 / 2 + 2 * (t.val - 3 / 4) ≤ 1 / 2) := by linarith
              simp only [gfun, hfun, ht, h1, ↓reduceIte]; ring) }
      continuous_toFun := (hcg.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (hch.comp continuous_subtypeVal).subtype_mk _ }
  have hcomm := congrArg (fun k : Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1 ↦
    (k ⟨1 / 2, by norm_num, by norm_num⟩).val) (AbelianHomeomorphismGroup.out f g)
  have h1 : ((f.trans g) ⟨1 / 2, by norm_num, by norm_num⟩).val = 3 / 8 := by
    change gfun ((1 / 2 : ℝ) ^ (2 : ℝ)) = 3 / 8
    have : (1 / 2 : ℝ) ^ (2 : ℝ) = 1 / 4 := by norm_num
    rw [this]; norm_num [gfun]
  have h2 : ((g.trans f) ⟨1 / 2, by norm_num, by norm_num⟩).val = 9 / 16 := by
    change (gfun (1 / 2)) ^ (2 : ℝ) = 9 / 16
    have : gfun (1 / 2) = 3 / 4 := by norm_num [gfun]
    rw [this]; norm_num
  rw [h1, h2] at hcomm
  norm_num at hcomm

/-- Every autohomeomorphism of `[0, 1)` is strictly increasing. -/
private lemma halfOpenInterval_strictMono (f : Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1)
    {a b : Set.Ico (0 : ℝ) 1} (hab : a.val < b.val) : (f a).val < (f b).val := by
  have hne : (f a).val ≠ (f b).val := fun heq ↦
    hab.ne (congrArg Subtype.val (f.injective (Subtype.ext heq)))
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · exact hlt
  · exfalso
    have h0 : f ⟨0, le_rfl, zero_lt_one⟩ = ⟨0, le_rfl, zero_lt_one⟩ :=
      halfOpenInterval_fixes_zero f
    have hfb0 : (0 : ℝ) < (f b).val := lt_of_le_of_ne (f b).property.1 fun heq ↦ by
      have : f b = f ⟨0, le_rfl, zero_lt_one⟩ := (Subtype.ext heq.symm).trans h0.symm
      have hb0 : b.val = 0 := congrArg Subtype.val (f.injective this)
      linarith [a.property.1]
    let g : ℝ → ℝ := fun t ↦ (f ⟨max 0 (min t a.val), le_max_left _ _,
      lt_of_le_of_lt (max_le a.property.1 (min_le_right _ _)) a.property.2⟩).val
    have hg_cont : Continuous g :=
      continuous_subtypeVal.comp (f.continuous.comp
        ((continuous_const.max (continuous_id.min continuous_const)).subtype_mk _))
    have hg0 : g 0 = 0 := by
      have harg : (⟨max 0 (min 0 a.val), le_max_left _ _,
          lt_of_le_of_lt (max_le a.property.1 (min_le_right _ _)) a.property.2⟩ :
            Set.Ico (0 : ℝ) 1) = ⟨0, le_rfl, zero_lt_one⟩ :=
        Subtype.ext (show max 0 (min 0 a.val) = 0 by rw [min_eq_left a.property.1, max_self])
      change (f _).val = 0
      rw [harg, h0]
    have hga : g a.val = (f a).val := by
      have harg : (⟨max 0 (min a.val a.val), le_max_left _ _,
          lt_of_le_of_lt (max_le a.property.1 (min_le_right _ _)) a.property.2⟩ :
            Set.Ico (0 : ℝ) 1) = a :=
        Subtype.ext (show max 0 (min a.val a.val) = a.val by
          rw [min_self, max_eq_right a.property.1])
      change (f _).val = (f a).val
      rw [harg]
    obtain ⟨t, ht, hgt_eq⟩ := intermediate_value_Icc a.property.1 hg_cont.continuousOn
      (show (f b).val ∈ Icc (g 0) (g a.val) by rw [hg0, hga]; exact ⟨hfb0.le, hgt.le⟩)
    have harg : (⟨max 0 (min t a.val), le_max_left _ _,
        lt_of_le_of_lt (max_le a.property.1 (min_le_right _ _)) a.property.2⟩ : Set.Ico (0 : ℝ) 1) =
        b := f.injective (Subtype.ext hgt_eq)
    have ht_eq : t = b.val := by
      have := congrArg Subtype.val harg
      dsimp at this
      rwa [min_eq_left ht.2, max_eq_right ht.1] at this
    linarith [ht.2]

/-- `[0, 1)` has a compact-open topological homeomorphism group (locally compact + monotonicity). -/
theorem halfOpenInterval_compactOpenHomeoGroup : CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := by
  let : TopologicalSpace (Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1) :=
    compactOpenHomeoTopology (Set.Ico (0 : ℝ) 1)
  have : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
    IsLocallyClosed.locallyCompactSpace
      (isClosed_Ici.isLocallyClosed.inter isOpen_Iio.isLocallyClosed)
  refine ⟨?_, ?_⟩
  · rw [continuous_induced_rng]
    have h1 : Continuous (fun p : (Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1) ×
          (Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    have h2 : Continuous (fun q : C(Set.Ico (0 : ℝ) 1, Set.Ico (0 : ℝ) 1) ×
          C(Set.Ico (0 : ℝ) 1, Set.Ico (0 : ℝ) 1) ↦ q.2.comp q.1) :=
      ContinuousMap.continuous_comp'
    convert h2.comp h1 using 1
    funext ⟨f, g⟩; ext x; rfl
  · rw [continuous_induced_rng]
    change Continuous (fun h : Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1 ↦ h.symm.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    rw [isOpen_iff_forall_mem_open]
    intro f₀ hf₀
    have hloc : ∀ y ∈ K, ∃ (p q : Set.Ico (0 : ℝ) 1) (a b : ℝ),
        p.val < q.val ∧ (∀ z : Set.Ico (0 : ℝ) 1, p.val ≤ z.val → z.val ≤ q.val → z ∈ U) ∧
        a < y.val ∧ y.val < b ∧
        ((p.val = 0 ∧ a < 0 ∧ b < (f₀ q).val) ∨ ((f₀ p).val < a ∧ b < (f₀ q).val)) := fun y hyK ↦ by
      set x := f₀.symm y
      have hxU : x ∈ U := hf₀ hyK
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
      have hfx : f₀ x = y := f₀.apply_symm_apply y
      by_cases hx0 : x.val = 0
      · have hqval : 0 < min (ε / 2) ((1 - x.val) / 2) :=
          lt_min (by linarith) (by linarith [x.property.2])
        let q : Set.Ico (0 : ℝ) 1 := ⟨min (ε / 2) ((1 - x.val) / 2), hqval.le,
          lt_of_le_of_lt (min_le_right _ _) (by linarith [x.property.1, x.property.2])⟩
        let p : Set.Ico (0 : ℝ) 1 := ⟨0, le_rfl, zero_lt_one⟩
        have hpx : p = x := Subtype.ext hx0.symm
        have hy0 : y.val = 0 := by
          have : y = f₀ p := hpx ▸ hfx.symm
          rw [this, halfOpenInterval_fixes_zero f₀]
        have hfq0 : 0 < (f₀ q).val := by
          have := halfOpenInterval_strictMono f₀ (a := p) (b := q) hqval
          rwa [halfOpenInterval_fixes_zero f₀] at this
        refine ⟨p, q, -1, (f₀ q).val / 2, hqval, fun z hzp hzq ↦ ?_, by linarith, by linarith,
          Or.inl ⟨rfl, by norm_num, by linarith⟩⟩
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx0, sub_zero,
          abs_of_nonneg z.property.1]
        exact lt_of_le_of_lt (hzq.trans (min_le_left _ _)) (by linarith)
      · have hxpos : 0 < x.val := lt_of_le_of_ne x.property.1 (Ne.symm hx0)
        let δ := min (ε / 2) (min (x.val / 2) ((1 - x.val) / 2))
        have hδpos : 0 < δ :=
          lt_min (by linarith) (lt_min (by linarith) (by linarith [x.property.2]))
        let p : Set.Ico (0 : ℝ) 1 := ⟨x.val - δ,
          by have : δ ≤ x.val / 2 := (min_le_right _ _).trans (min_le_left _ _); linarith,
          by linarith [x.property.2]⟩
        let q : Set.Ico (0 : ℝ) 1 := ⟨x.val + δ, by linarith,
          by have : δ ≤ (1 - x.val) / 2 := (min_le_right _ _).trans (min_le_right _ _); linarith⟩
        have h1 : (f₀ p).val < y.val := by
          rw [← hfx]; exact halfOpenInterval_strictMono f₀ (by dsimp [p]; linarith)
        have h2 : y.val < (f₀ q).val := by
          rw [← hfx]; exact halfOpenInterval_strictMono f₀ (by dsimp [q]; linarith)
        refine ⟨p, q, ((f₀ p).val + y.val) / 2, (y.val + (f₀ q).val) / 2, by dsimp [p, q]; linarith,
          fun z hzp hzq ↦ ?_, by linarith, by linarith, Or.inr ⟨by linarith, by linarith⟩⟩
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
        have hδε : δ ≤ ε / 2 := min_le_left _ _
        exact ⟨by dsimp [p] at hzp; linarith, by dsimp [q] at hzq; linarith⟩
    choose pf qf af bf hlt hsub hya hyb hside using hloc
    have hcov : K ⊆ ⋃ y : K,
        {z : Set.Ico (0 : ℝ) 1 | af y.val y.property < z.val ∧ z.val < bf y.val y.property} :=
      fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hya y hy, hyb y hy⟩
    obtain ⟨s, hs⟩ := hKc.elim_finite_subcover
      (fun y : K ↦
        {z : Set.Ico (0 : ℝ) 1 | af y.val y.property < z.val ∧ z.val < bf y.val y.property})
      (fun _ ↦ (isOpen_lt continuous_const continuous_subtypeVal).inter
        (isOpen_lt continuous_subtypeVal continuous_const)) hcov
    let W : Set (Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1) := ⋂ i ∈ s,
      if (pf i.val i.property).val = 0 ∧ af i.val i.property < 0 ∧
          bf i.val i.property < (f₀ (qf i.val i.property)).val then
        Homeomorph.toContinuousMap ⁻¹' {f : C(Set.Ico (0 : ℝ) 1, Set.Ico (0 : ℝ) 1) |
          MapsTo f {qf i.val i.property} {z | bf i.val i.property < z.val}}
      else
        (Homeomorph.toContinuousMap ⁻¹' {f : C(Set.Ico (0 : ℝ) 1, Set.Ico (0 : ℝ) 1) |
          MapsTo f {pf i.val i.property} {z | z.val < af i.val i.property}}) ∩
        (Homeomorph.toContinuousMap ⁻¹' {f : C(Set.Ico (0 : ℝ) 1, Set.Ico (0 : ℝ) 1) |
          MapsTo f {qf i.val i.property} {z | bf i.val i.property < z.val}})
    refine ⟨W, ?_, ?_, ?_⟩
    · intro f hfW y hyK
      have hycov := hs hyK
      simp only [mem_iUnion] at hycov
      obtain ⟨i, his, hyIoo⟩ := hycov
      have hfi := mem_iInter₂.1 hfW i his
      have hbounds : (f (pf i.val i.property)).val ≤ y.val ∧
          y.val ≤ (f (qf i.val i.property)).val := by
        by_cases hcond : (pf i.val i.property).val = 0 ∧ af i.val i.property < 0 ∧
            bf i.val i.property < (f₀ (qf i.val i.property)).val
        · simp only [hcond] at hfi
          have hp0 : pf i.val i.property = ⟨0, le_rfl, zero_lt_one⟩ := Subtype.ext hcond.1
          rw [hp0, halfOpenInterval_fixes_zero f]
          exact ⟨y.property.1, (hyIoo.2.trans (hfi (mem_singleton _))).le⟩
        · simp only [hcond, ↓reduceIte] at hfi
          exact ⟨((hfi.1 (mem_singleton _)).trans hyIoo.1).le,
            (hyIoo.2.trans (hfi.2 (mem_singleton _))).le⟩
      have hfp_le : (pf i.val i.property).val ≤ (f.symm y).val := by
        by_contra hlt'
        have := halfOpenInterval_strictMono f (not_le.1 hlt')
        rw [f.apply_symm_apply] at this
        linarith [hbounds.1]
      have hfq_le : (f.symm y).val ≤ (qf i.val i.property).val := by
        by_contra hlt'
        have := halfOpenInterval_strictMono f (not_le.1 hlt')
        rw [f.apply_symm_apply] at this
        linarith [hbounds.2]
      exact hsub i.val i.property (f.symm y) hfp_le hfq_le
    · refine s.finite_toSet.isOpen_biInter fun i _ ↦ ?_
      split_ifs
      · exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
            (isOpen_lt continuous_const continuous_subtypeVal)).preimage continuous_induced_dom
      · exact ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
            (isOpen_lt continuous_subtypeVal continuous_const)).preimage
              continuous_induced_dom).inter
          ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
            (isOpen_lt continuous_const continuous_subtypeVal)).preimage continuous_induced_dom)
    · refine mem_iInter₂.2 fun i _ ↦ ?_
      rcases hside i.val i.property with h1 | h2
      · simp only [h1, and_self, ↓reduceIte]
        exact fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h1.2.2
      · by_cases h1 : (pf i.val i.property).val = 0 ∧ af i.val i.property < 0 ∧
            bf i.val i.property < (f₀ (qf i.val i.property)).val
        · simp only [h1]
          exact fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h1.2.2
        · simp only [h1, ↓reduceIte]
          exact ⟨fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h2.1,
            fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h2.2⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ClopenHomeoGroup
section _Consolidated_007

/-!
# Compact-open homeomorphism groups of clopen subspaces

A clopen subspace and its complement decompose the ambient space as a topological sum.
In the fourteen-set example an interval between irrational cuts gives a clopen copy of
the rationals, while in its complement two rational cuts give a clopen copy of Baire
space. Hence both homeomorphism groups fail to be topological groups in the compact-open
topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- The compact-open group property passes to every clopen subspace. -/
theorem compactOpenHomeoGroup_of_isClopen {X : Type*} [TopologicalSpace X]
    [CompactOpenHomeoGroup X] {s : Set X} (hs : IsClopen s) : CompactOpenHomeoGroup s := by
  classical
  let e : s ⊕ ↥(sᶜ) ≃ₜ X := (Equiv.Set.sumCompl s).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hs.isOpen.isOpenMap_subtypeVal, hs.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : CompactOpenHomeoGroup (s ⊕ ↥(sᶜ)) :=
    (Homeomorph.compactOpenHomeoGroup_iff e).mpr inferInstance
  exact sum_compactOpenHomeoGroup_reflects_left (Y := ↥(sᶜ))

open Set Topology ClosureComplementSubsets

/-- Cutting a real subspace at two omitted points gives a clopen subspace. -/
theorem compactOpenHomeoGroup_between {s : Set ℝ} [CompactOpenHomeoGroup s]
    {a b : ℝ} (ha : a ∉ s) (hb : b ∉ s) : CompactOpenHomeoGroup ↥(Ioo a b ∩ s) := by
  have hc : IsClopen (Subtype.val ⁻¹' Ioo a b : Set s) := by
    refine ⟨?_, isOpen_Ioo.preimage continuous_subtypeVal⟩
    have he : (Subtype.val ⁻¹' Ioo a b : Set s) = Subtype.val ⁻¹' Icc a b := by
      ext x
      exact ⟨fun h ↦ ⟨h.1.le, h.2.le⟩, fun h ↦
        ⟨lt_of_le_of_ne h.1 (fun e ↦ ha (e.symm ▸ x.property)),
          lt_of_le_of_ne h.2 (fun e ↦ hb (e ▸ x.property))⟩⟩
    rw [he]
    exact isClosed_Icc.preimage continuous_subtypeVal
  have e := IsEmbedding.subtypeVal.homeomorphImage (Subtype.val ⁻¹' Ioo a b : Set s)
  rw [image_preimage_eq_inter_range, Subtype.range_coe] at e
  exact (Homeomorph.compactOpenHomeoGroup_iff e).mp (compactOpenHomeoGroup_of_isClopen hc)

private theorem original_iff_rat {x : ℝ} (h : x ∈ Ioo (7 : ℝ) 8) :
    x ∈ original ↔ x ∈ range ((↑) : ℚ → ℝ) := by
  refine ⟨fun hx ↦ ?_, fun hr ↦ Or.inl (Or.inr ⟨hr, h.1.le, h.2⟩)⟩
  have hm : (⟨x, hx⟩ : OriginalSpace) ∈ range rationalOpenInclusion := by
    rw [range_rationalOpenInclusion]
    exact h
  obtain ⟨q, hq⟩ := hm
  exact ⟨q.val, congrArg Subtype.val hq⟩

private theorem rational_interval_homeomorph {a b : ℝ} (hab : a < b) :
    Nonempty (↥(Ioo a b ∩ range ((↑) : ℚ → ℝ)) ≃ₜ ℚ) := by
  let S := Ioo a b ∩ range ((↑) : ℚ → ℝ)
  have btwn : ∀ x y : ℝ, a ≤ x → x < y → y ≤ b → ∃ z : S, x < z.val ∧ z.val < y := by
    intro x y hx hxy hy
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hxy
    exact ⟨⟨q, ⟨hx.trans_lt hq, hq'.trans_le hy⟩, q, rfl⟩, hq, hq'⟩
  have : Countable S := ((countable_range ((↑) : ℚ → ℝ)).mono inter_subset_right).to_subtype
  have : Nonempty S := (btwn a b le_rfl hab le_rfl).nonempty
  have : DenselyOrdered S := ⟨fun x y h ↦ btwn x y x.property.1.1.le h y.property.1.2.le⟩
  have : NoMinOrder S := ⟨fun x ↦
    let ⟨z, _, hz⟩ := btwn a x le_rfl x.property.1.1 x.property.1.2.le
    ⟨z, hz⟩⟩
  have : NoMaxOrder S := ⟨fun x ↦
    let ⟨z, hz, _⟩ := btwn x b x.property.1.1.le x.property.1.2 le_rfl
    ⟨z, hz⟩⟩
  have : OrderTopology S := by
    apply induced_orderTopology' (Subtype.val : S → ℝ) Iff.rfl
    · intro x y hy
      obtain ⟨z, hz, hzx⟩ := btwn (max a y) x (le_max_left _ _)
        (max_lt x.property.1.1 hy) x.property.1.2.le
      exact ⟨z, hzx, (le_max_right _ _).trans hz.le⟩
    · intro x y hy
      obtain ⟨z, hxz, hz⟩ := btwn x (min b y) x.property.1.1.le
        (lt_min x.property.1.2 hy) (min_le_left _ _)
      exact ⟨z, hxz, hz.le.trans (min_le_right _ _)⟩
  obtain ⟨e⟩ := Order.iso_of_countable_dense S ℚ
  exact ⟨e.toHomeomorph⟩

/-- The clopen rational interval obstructs the compact-open group property of the original set. -/
theorem original_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup OriginalSpace := by
  intro h
  obtain ⟨a, ha, ha7, ha8⟩ := exists_irrational_btwn (show (7 : ℝ) < 8 by norm_num)
  obtain ⟨b, hb, hab, hb8⟩ := exists_irrational_btwn ha8
  have hna : a ∉ original := fun h ↦ ha ((original_iff_rat ⟨ha7, ha8⟩).mp h)
  have hnb : b ∉ original := fun h ↦ hb ((original_iff_rat ⟨ha7.trans hab, hb8⟩).mp h)
  have hc := compactOpenHomeoGroup_between hna hnb
  have he : Ioo a b ∩ original = Ioo a b ∩ range ((↑) : ℚ → ℝ) := by
    ext x
    exact and_congr_right fun hx ↦ original_iff_rat ⟨ha7.trans hx.1, hx.2.trans hb8⟩
  rw [he] at hc
  obtain ⟨e⟩ := rational_interval_homeomorph hab
  exact rat_not_compactOpenHomeoGroup ((Homeomorph.compactOpenHomeoGroup_iff e).mp hc)

private theorem irrational_interval_homeomorph {a b : ℝ} (hab : a < b) :
    Nonempty (↥(Ioo a b ∩ {x | Irrational x}) ≃ₜ (ℕ → ℕ)) := by
  let S := Ioo a b ∩ {x | Irrational x}
  have : Nonempty S := (dense_irrational.inter_open_nonempty (Ioo a b) isOpen_Ioo
    (nonempty_Ioo.mpr hab)).to_subtype
  have : PolishSpace S :=
    (isOpen_Ioo.isGδ.inter IsGδ.setOfPred_irrational).polishSpace
  have : NowhereLocallyCompactSpace S := by
    refine ⟨fun K hK ↦ Set.eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
    obtain ⟨U, hU, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
    let V := U ∩ Ioo a b
    have hV : IsOpen V := hU.inter isOpen_Ioo
    have hxV : x.val ∈ V := ⟨show x ∈ Subtype.val ⁻¹' U by rw [he]; exact hx, x.property.1⟩
    have hd : Dense (range ((↑) : ℚ → ℝ)) := Rat.denseRange_cast
    obtain ⟨y, hy, hyq⟩ := hd.inter_open_nonempty V hV ⟨_, hxV⟩
    have hsub : V ∩ {z | Irrational z} ⊆ (Subtype.val '' K : Set ℝ) := by
      rintro z ⟨⟨hzU, hzI⟩, hzi⟩
      refine ⟨⟨z, hzI, hzi⟩, interior_subset ?_, rfl⟩
      rw [← he]
      exact hzU
    have hyK := closure_minimal hsub (hK.image continuous_subtypeVal).isClosed
      (dense_irrational.open_subset_closure_inter hV hy)
    obtain ⟨z, _, rfl⟩ := hyK
    exact z.property.2 hyq
  have : EmbeddableInRealLine S := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : ZeroDimensionalSpace S :=
    PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
  exact PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish

/-- The complement contains a clopen copy of Baire space, obstructing the group property. -/
theorem complement_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup ComplementSpace := by
  intro h
  have h7 : (7 : ℝ) ∉ originalᶜ :=
    fun hn ↦ hn (Or.inl (Or.inr ⟨⟨7, by norm_num⟩, by norm_num, by norm_num⟩))
  have hmid : (15 / 2 : ℝ) ∉ originalᶜ :=
    fun hn ↦ hn (Or.inl (Or.inr ⟨⟨15 / 2, by norm_num⟩, by norm_num, by norm_num⟩))
  have hc := compactOpenHomeoGroup_between h7 hmid
  have he : Ioo 7 (15 / 2) ∩ originalᶜ = Ioo (7 : ℝ) (15 / 2) ∩ {x | Irrational x} := by
    ext x
    exact and_congr_right fun hx ↦ not_congr
      (original_iff_rat ⟨hx.1, hx.2.trans (by norm_num)⟩)
  rw [he] at hc
  obtain ⟨e⟩ := irrational_interval_homeomorph (show (7 : ℝ) < 15 / 2 by norm_num)
  exact baire_not_compactOpenHomeoGroup ((Homeomorph.compactOpenHomeoGroup_iff e).mp hc)

end TopologyByExample.HomeoGroups

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CompactOpenHomeoProducts
section _Consolidated_008

/-!
# Compact-open homeomorphism groups of products

A homeomorphism of one factor extends to a product by fixing the other factor.
Restricting to a slice and projecting recovers its continuous map. When both factors are
R₁ and the other factor is nonempty, this transfers continuity of the group operations
from the product to the first factor. Splitting off a countable set of coordinates then
gives obstructions for arbitrary infinite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [R1Space X] [R1Space Y]

/-- The compact-open group property passes to the first factor if the second is nonempty. -/
theorem prod_compactOpenHomeoGroup_left [Nonempty Y] [CompactOpenHomeoGroup (X × Y)] :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace ((X × Y) ≃ₜ (X × Y)) := compactOpenHomeoTopology (X × Y)
  let emb : (X ≃ₜ X) → ((X × Y) ≃ₜ (X × Y)) := fun f ↦ f.prodCongr (Homeomorph.refl Y)
  let fst : C(X × Y, X) := ⟨Prod.fst, continuous_fst⟩
  let snd : C(X × Y, Y) := ⟨Prod.snd, continuous_snd⟩
  have he : Continuous emb := by
    rw [continuous_induced_rng]
    have h : Continuous (fun f : X ≃ₜ X ↦ f.toContinuousMap.comp fst) :=
      (ContinuousMap.continuous_precomp fst).comp continuous_induced_dom
    exact ContinuousMap.continuous_prodMk.comp (h.prodMk (continuous_const (y := snd)))
  let slice : C(X, X × Y) :=
    ⟨fun x ↦ (x, Classical.arbitrary Y), continuous_id.prodMk continuous_const⟩
  have hs : Continuous (fun g : (X × Y) ≃ₜ (X × Y) ↦ fst.comp (g.toContinuousMap.comp slice)) :=
    (ContinuousMap.continuous_postcomp fst).comp
      ((ContinuousMap.continuous_precomp slice).comp continuous_induced_dom)
  constructor
  · rw [continuous_induced_rng]
    exact hs.comp (CompactOpenHomeoGroup.continuous_comp.comp (he.prodMap he))
  · rw [continuous_induced_rng]
    exact hs.comp (CompactOpenHomeoGroup.continuous_symm.comp he)

/-- The compact-open group property passes to the second factor if the first is nonempty. -/
theorem prod_compactOpenHomeoGroup_right [Nonempty X] [CompactOpenHomeoGroup (X × Y)] :
    CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup (Y × X) :=
    (Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.prodComm X Y)).mp inferInstance
  exact prod_compactOpenHomeoGroup_left (Y := X)

/-- A nonempty family of identical factors reflects the compact-open group property. -/
theorem power_compactOpenHomeoGroup {ι : Type*} [Nonempty ι] [CompactOpenHomeoGroup (ι → X)] :
    CompactOpenHomeoGroup X := by
  classical
  rcases isEmpty_or_nonempty X with h | h
  · exact subsingleton_compactOpenHomeoGroup
  let i := Classical.arbitrary ι
  have : CompactOpenHomeoGroup (X × ({j // j ≠ i} → X)) :=
    (Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.funSplitAt X i)).mp inferInstance
  exact prod_compactOpenHomeoGroup_left (Y := {j // j ≠ i} → X)

/-- An infinite power has the countable power as a factor. -/
theorem infinitePower_compactOpenHomeoGroup {ι : Type*} [Infinite ι]
    [CompactOpenHomeoGroup (ι → X)] : CompactOpenHomeoGroup (ℕ → X) := by
  classical
  rcases isEmpty_or_nonempty X with h | h
  · exact subsingleton_compactOpenHomeoGroup
  let e := Infinite.natEmbedding ι
  let A := Set.range e
  let E := Homeomorph.piEquivPiSubtypeProd (· ∈ A) (fun _ ↦ X)
  have : CompactOpenHomeoGroup ((A → X) × (↥(Aᶜ) → X)) :=
    (Homeomorph.compactOpenHomeoGroup_iff E).mp inferInstance
  let F : (ℕ → X) ≃ₜ (A → X) :=
    Homeomorph.piCongrLeft (Y := fun _ : A ↦ X) (Equiv.ofInjective e e.injective)
  exact (Homeomorph.compactOpenHomeoGroup_iff F).mpr
    (prod_compactOpenHomeoGroup_left (Y := ↥(Aᶜ) → X))

/-- No infinite power of the real line has a compact-open topological homeomorphism group. -/
theorem infinitePower_real_not_compactOpenHomeoGroup {ι : Type*} [Infinite ι] :
    ¬CompactOpenHomeoGroup (ι → ℝ) :=
  fun _ ↦ realPower_not_compactOpenHomeoGroup (infinitePower_compactOpenHomeoGroup (ι := ι))

/-- No infinite power of the discrete naturals has the compact-open group property. -/
theorem infinitePower_nat_not_compactOpenHomeoGroup {ι : Type*} [Infinite ι] :
    ¬CompactOpenHomeoGroup (ι → ℕ) :=
  fun _ ↦ baire_not_compactOpenHomeoGroup (infinitePower_compactOpenHomeoGroup (ι := ι))

/-- A product of the rationals with any nonempty R₁ space fails the group property. -/
theorem rat_prod_not_compactOpenHomeoGroup [Nonempty Y] :
    ¬CompactOpenHomeoGroup (ℚ × Y) :=
  fun _ ↦ rat_not_compactOpenHomeoGroup (prod_compactOpenHomeoGroup_left (Y := Y))

/-- No nonempty power of the rationals has the compact-open group property. -/
theorem power_rat_not_compactOpenHomeoGroup {ι : Type*} [Nonempty ι] :
    ¬CompactOpenHomeoGroup (ι → ℚ) :=
  fun _ ↦ rat_not_compactOpenHomeoGroup (power_compactOpenHomeoGroup (ι := ι))

private theorem infinite_interval : Infinite unitInterval :=
  Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)

/-- The continuum power of the reals fails the compact-open group property. -/
theorem realsContinuumPower_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (unitInterval → ℝ) := by
  have := infinite_interval
  exact infinitePower_real_not_compactOpenHomeoGroup

/-- The continuum power of the naturals fails the compact-open group property. -/
theorem naturalsContinuumPower_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (unitInterval → ℕ) := by
  have := infinite_interval
  exact infinitePower_nat_not_compactOpenHomeoGroup

/-- The power of the naturals indexed by all subsets of the unit interval fails the
compact-open group property. -/
theorem naturalsSupercontinuumPower_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (Set unitInterval → ℕ) := by
  have := infinite_interval
  have : Infinite (Set unitInterval) := Infinite.of_injective _ Set.singleton_injective
  exact infinitePower_nat_not_compactOpenHomeoGroup

end TopologyByExample.HomeoGroups

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.HomeomorphismGroupBoost
section _Consolidated_009

/-!
# Additional obstruction theorems, operator transfers, and landmark evaluations

This file proves high-impact exclusion theorems, sharper operator transfer rules, and remaining
landmark-space evaluations for the homeomorphism-groups study:

* General obstructions:
  - `countable_not_discrete_not_cdh`: countable non-discrete spaces are not CDH.
  - `separable_t1_cdh_torsion_discrete`: separable `T₁` CDH spaces with torsion `Homeo(X)` are
    discrete.
  - `finiteHomeo_finitelyManyOrbits_finite`: finite `Homeo(X)` and finitely many orbits imply `X`
    is finite.
  - `finiteHomeo_t1_openOrbits_discrete`: finite `Homeo(X)`, `T₁`, and open orbits imply `X` is
    discrete.
  - `locallyCompact_locallyConnected_t2_compactOpenHomeoGroup`: Arens's theorem (1946) that the
    compact-open topology makes `Homeo(X)` a topological group for every locally compact, locally
    connected Hausdorff space `X`.
* Operator transfers:
  - `closedExtension_finite_iff`, `openExtension_finite_iff`.
  - `closedExtension_compactOpenHomeoGroup_iff`, `openExtension_compactOpenHomeoGroup_iff`.
  - `closedExtension_not_cdh`, `openExtension_not_cdh`.
  - `sum_slh`, `prod_not_uniquelyHomogeneous_left`, `prod_not_uniquelyHomogeneous_right`,
    `prod_slh_of_discrete_left`, `prod_slh_of_discrete_right`.
  - `sum_preserves_inl_of_discrete_noIso` and `sum_preserves_inl_of_noIso_discrete`.
* Landmark evaluations:
  - `baire_not_torsion`, `cantor_not_torsion`, `discreteReals_admitsGroup`,
    `dyadicSolenoid_not_uniquelyHomogeneous`, `plane_slh`, `plane_not_torsion`, `plane_not_hfpp`,
    `sphere_slh`, and concrete wrappers for multiple rigid dendrites.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

universe u v

/-! ### 1. High-impact general obstruction theorems -/

/-- Every countable non-discrete space fails to be countable dense homogeneous: deleting a
non-isolated point from the whole space yields a proper countable dense subset. -/
theorem countable_not_discrete_not_cdh {X : Type u} [TopologicalSpace X] [Countable X]
    (hnd : ¬DiscreteTopology X) : ¬CountableDenseHomogeneousSpace X := by
  intro hcdh
  have hex : ∃ x₀ : X, ¬IsOpen ({x₀} : Set X) := by
    by_contra h
    push Not at h
    exact hnd (discreteTopology_iff_isOpen_singleton.2 h)
  obtain ⟨x₀, hx₀⟩ := hex
  have hdense : Dense ({x₀}ᶜ : Set X) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨u, hu⟩
    by_cases hux : u = x₀
    · subst hux
      by_contra hne
      have hsub : U = {u} := by
        ext y
        simp only [mem_singleton_iff]
        refine ⟨fun hy ↦ ?_, fun hy ↦ hy ▸ hu⟩
        by_contra hyu
        exact hne ⟨y, hy, hyu⟩
      exact hx₀ (hsub ▸ hUo)
    · exact ⟨u, hu, hux⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out univ ({x₀}ᶜ)
    (Set.to_countable _) dense_univ (Set.to_countable _) hdense
  have hmem : x₀ ∈ h '' (univ : Set X) := ⟨h.symm x₀, mem_univ _, h.apply_symm_apply x₀⟩
  rw [hh] at hmem
  exact hmem rfl

/-- A separable `T₁` countable dense homogeneous space with torsion homeomorphism group is
discrete. -/
theorem separable_t1_cdh_torsion_discrete {X : Type u} [TopologicalSpace X]
    [SeparableSpace X] [T1Space X] [CountableDenseHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : DiscreteTopology X := by
  by_contra hnd
  have hex : ∃ x₀ : X, ¬IsOpen ({x₀} : Set X) := by
    by_contra h
    push Not at h
    exact hnd (discreteTopology_iff_isOpen_singleton.2 h)
  obtain ⟨x₀, hx₀⟩ := hex
  obtain ⟨D₀, hD₀c, hD₀d⟩ := SeparableSpace.exists_countable_dense (α := X)
  let D : Set X := insert x₀ D₀
  let D' : Set X := D \ {x₀}
  have hDc : D.Countable := hD₀c.insert x₀
  have hDd : Dense D := hD₀d.mono (subset_insert x₀ D₀)
  have hD'c : D'.Countable := hDc.mono sdiff_subset
  have hD'd : Dense D' := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    have hU'o : IsOpen (U \ {x₀}) := hUo.sdiff isClosed_singleton
    have hU'ne : (U \ {x₀}).Nonempty := by
      obtain ⟨u, hu⟩ := hUne
      by_cases hux : u = x₀
      · subst hux
        by_contra hemp
        rw [not_nonempty_iff_eq_empty] at hemp
        have hsub : U = {u} := by
          ext y
          simp only [mem_singleton_iff]
          refine ⟨fun hy ↦ ?_, fun hy ↦ hy ▸ hu⟩
          by_contra hyu
          exact Set.notMem_empty y (hemp ▸ ⟨hy, hyu⟩)
        exact hx₀ (hsub ▸ hUo)
      · exact ⟨u, hu, hux⟩
    obtain ⟨y, hyU', hyD⟩ := dense_iff_inter_open.1 hDd (U \ {x₀}) hU'o hU'ne
    exact ⟨y, hyU'.1, hyD, hyU'.2⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D D' hDc hDd hD'c hD'd
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hsub : ∀ k : ℕ, 0 < k → (h : X → X)^[k] '' D ⊆ D' := by
    intro k hk
    induction k with
    | zero => omega
    | succ m ih =>
      cases m with
      | zero => simp [hh]
      | succ r =>
        rw [Function.iterate_succ', image_comp]
        have hprev : (h : X → X)^[r + 1] '' D ⊆ D := (ih (Nat.succ_pos r)).trans sdiff_subset
        exact (image_mono hprev).trans (by rw [hh])
  have hx₀D : x₀ ∈ D := mem_insert x₀ D₀
  have hmem : (h : X → X)^[n] x₀ ∈ D' := hsub n hn ⟨x₀, hx₀D, rfl⟩
  rw [congrFun hiter x₀] at hmem
  exact hmem.2 rfl

/-- If `Homeo(X)` is finite and has finitely many orbits on `X`, then `X` is finite. -/
theorem finiteHomeo_finitelyManyOrbits_finite {X : Type u} [TopologicalSpace X]
    [FiniteHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] : Finite X := by
  have _ : Finite (X ≃ₜ X) := FiniteHomeomorphismGroup.out
  obtain ⟨S, hSf, hScov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.1
    ‹FinitelyManyOrbitsSpace X›
  have _ : Finite S := hSf.to_subtype
  have hsurj : Surjective (fun p : (X ≃ₜ X) × S ↦ p.1 p.2.val) := fun x ↦ by
    obtain ⟨s, hs, h, hhs⟩ := hScov x
    exact ⟨(h, ⟨s, hs⟩), hhs⟩
  exact Finite.of_surjective _ hsurj

/-- A `T₁` space with finite homeomorphism group and open orbits is discrete. -/
theorem finiteHomeo_t1_openOrbits_discrete {X : Type u} [TopologicalSpace X]
    [FiniteHomeomorphismGroup X] [T1Space X] [OpenOrbitsSpace X] : DiscreteTopology X := by
  have _ : Finite (X ≃ₜ X) := FiniteHomeomorphismGroup.out
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  let O : Set X := {y | ∃ h : X ≃ₜ X, h x = y}
  have hOo : IsOpen O := OpenOrbitsSpace.out x
  have hOf : O.Finite := (Set.finite_univ.image fun h : X ≃ₜ X ↦ h x).subset fun y ⟨h, hh⟩ ↦
    ⟨h, mem_univ _, hh⟩
  have hdiff_cl : IsClosed (O \ {x}) := (hOf.subset sdiff_subset).isClosed
  have heq : ({x} : Set X) = O \ (O \ {x}) := by
    ext y
    simp only [mem_singleton_iff, Set.mem_sdiff, not_and, not_not]
    exact ⟨fun hy ↦ ⟨⟨Homeomorph.refl X, hy.symm⟩, fun _ ↦ hy⟩, fun ⟨h1, h2⟩ ↦ h2 h1⟩
  rw [heq]
  exact hOo.sdiff hdiff_cl

/-- Arens's theorem (1946): for every locally compact, locally connected Hausdorff space `X`,
the compact-open topology makes `Homeo(X)` a topological group. -/
theorem locallyCompact_locallyConnected_t2_compactOpenHomeoGroup {X : Type u} [TopologicalSpace X]
    [LocallyCompactSpace X] [LocallyConnectedSpace X] [T2Space X] : CompactOpenHomeoGroup X := by
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hcomp : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) := by
    rw [continuous_induced_rng]
    change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ (p.1.trans p.2).toContinuousMap)
    have hfun : (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ (p.1.trans p.2).toContinuousMap) =
        fun p ↦ p.2.toContinuousMap.comp p.1.toContinuousMap := by
      ext ⟨f, g⟩ x; rfl
    rw [hfun]
    have hcomp_c : Continuous (fun p : C(X, X) × C(X, X) ↦ p.2.comp p.1) :=
      ContinuousMap.continuous_comp'
    have hcoe : Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
      continuous_induced_dom
    exact hcomp_c.comp ((hcoe.comp continuous_fst).prodMk (hcoe.comp continuous_snd))
  have hinv_refl : ∀ (K U : Set X), IsCompact K → IsOpen U → K ⊆ U →
      ∃ W : Set (X ≃ₜ X), IsOpen W ∧ Homeomorph.refl X ∈ W ∧
        ∀ h ∈ W, MapsTo h.symm K U := by
    intro K U hKc hUo hKU
    have hVex : ∀ x : K, ∃ N : Set X, IsCompact N ∧ x.val ∈ interior N ∧ N ⊆ U := fun x ↦
      exists_compact_subset hUo (hKU x.property)
    choose N hNc hNint hNU using hVex
    have hKcov : K ⊆ ⋃ x : K, interior (N x) := fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, hNint ⟨x, hx⟩⟩
    obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (fun x : K ↦ interior (N x))
      (fun _ ↦ isOpen_interior) hKcov
    let V : Set X := ⋃ x ∈ t, interior (N x)
    have hVo : IsOpen V := isOpen_biUnion fun _ _ ↦ isOpen_interior
    have hKV : K ⊆ V := ht
    have hVcl_sub : closure V ⊆ ⋃ x ∈ t, N x :=
      closure_minimal (iUnion₂_mono fun _ _ ↦ interior_subset)
        (t.finite_toSet.isClosed_biUnion fun a _ ↦ (hNc a).isClosed)
    have hVcl_c : IsCompact (closure V) :=
      (t.isCompact_biUnion fun a _ ↦ hNc a).of_isClosed_subset isClosed_closure hVcl_sub
    have hVcl_U : closure V ⊆ U := hVcl_sub.trans (iUnion₂_subset fun a _ ↦ hNU a)
    let B : Set X := frontier V
    have hBc : IsCompact B :=
      hVcl_c.of_isClosed_subset isClosed_frontier frontier_subset_closure
    have hCex : ∀ x : K, ∃ C : Set X, x.val ∈ C ∧ IsOpen C ∧ IsConnected C ∧
        IsCompact (closure C) ∧ closure C ⊆ V := fun x ↦ by
      obtain ⟨L, hLc, hLint, hLV⟩ := exists_compact_subset hVo (hKV x.property)
      let C : Set X := connectedComponentIn (interior L) x.val
      have hCo : IsOpen C := isOpen_interior.connectedComponentIn
      have hxC : x.val ∈ C := mem_connectedComponentIn hLint
      have hCc : IsConnected C := ⟨⟨x.val, hxC⟩, isPreconnected_connectedComponentIn⟩
      have hCL : C ⊆ L := (connectedComponentIn_subset (interior L) x.val).trans interior_subset
      have hCcl_L : closure C ⊆ L := closure_minimal hCL hLc.isClosed
      exact ⟨C, hxC, hCo, hCc, hLc.of_isClosed_subset isClosed_closure hCcl_L,
        hCcl_L.trans hLV⟩
    choose C hxC hCo hCc hCcl_c hCcl_V using hCex
    obtain ⟨s, hs⟩ := hKc.elim_finite_subcover C hCo
      (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hxC ⟨x, hx⟩⟩)
    let K' : Set X := ⋃ a ∈ s, closure (C a)
    have hK'c : IsCompact K' := s.isCompact_biUnion fun a _ ↦ hCcl_c a
    have hK'V : K' ⊆ V := iUnion₂_subset fun a _ ↦ hCcl_V a
    let W₀ : Set (X ≃ₜ X) :=
      Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f B K'ᶜ}
    let W₁ : Set (X ≃ₜ X) :=
      ⋂ a ∈ s, Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {a.val} (C a)}
    refine ⟨W₀ ∩ W₁, ?_, ?_, ?_⟩
    · refine IsOpen.inter ?_ ?_
      · exact (ContinuousMap.isOpen_setOfPred_mapsTo hBc hK'c.isClosed.isOpen_compl).preimage
          continuous_induced_dom
      · exact s.finite_toSet.isOpen_biInter fun a _ ↦
          (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton (hCo a)).preimage
            continuous_induced_dom
    · refine ⟨?_, ?_⟩
      · intro b hb hmem
        exact hb.2 (hVo.interior_eq.symm ▸ hK'V hmem)
      · simp only [W₁, mem_iInter, mem_preimage, mem_ofPred_eq, MapsTo, mem_singleton_iff,
          Homeomorph.coe_toContinuousMap, Homeomorph.refl_apply]
        intro a _ y hy
        exact hy ▸ hxC a
    · intro h ⟨hW₀, hW₁⟩ y hyK
      obtain ⟨a, has, hyC⟩ := mem_iUnion₂.1 (hs hyK)
      have hha : h a.val ∈ C a := (mem_iInter₂.1 hW₁ a has) rfl
      have hSconn : IsPreconnected (h.symm '' C a) :=
        (hCc a).isPreconnected.image h.symm h.symm.continuous.continuousOn
      have hS_no_fr : Disjoint (h.symm '' C a) (frontier V) := by
        rw [disjoint_left]
        rintro z ⟨w, hwC, rfl⟩ hzB
        have hmemK' : w ∈ K' := mem_iUnion₂.2 ⟨a, has, subset_closure hwC⟩
        have hnot := hW₀ hzB
        change h (h.symm w) ∉ K' at hnot
        rw [h.apply_symm_apply] at hnot
        exact hnot hmemK'
      have hS_sub : h.symm '' C a ⊆ V ∪ (closure V)ᶜ := by
        intro z hz
        by_cases hzcl : z ∈ closure V
        · left
          by_contra hzV
          exact disjoint_left.1 hS_no_fr hz ⟨hzcl, by rwa [hVo.interior_eq]⟩
        · exact Or.inr hzcl
      have hS_meet : ((h.symm '' C a) ∩ V).Nonempty :=
        ⟨a.val, ⟨h a.val, hha, h.symm_apply_apply a.val⟩, hKV a.property⟩
      have hS_in_V : h.symm '' C a ⊆ V := by
        intro z hz
        rcases hS_sub hz with hzV | hzout
        · exact hzV
        · exfalso
          have hsep := hSconn V (closure V)ᶜ hVo isClosed_closure.isOpen_compl hS_sub hS_meet
            ⟨z, hz, hzout⟩
          obtain ⟨w, _, hwV, hwout⟩ := hsep
          exact hwout (subset_closure hwV)
      exact hVcl_U (subset_closure (hS_in_V ⟨y, hyC, rfl⟩))
  have hsymm : Continuous (fun h : X ≃ₜ X ↦ h.symm) := by
    rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro h₀ hh₀
    have hsub' : h₀.symm '' K ⊆ U := image_subset_iff.2 hh₀
    obtain ⟨W, hWo, hreflW, hWmap⟩ :=
      hinv_refl (h₀.symm '' K) U (hKc.image h₀.symm.continuous) hUo hsub'
    have hpre_o : IsOpen ((fun h : X ≃ₜ X ↦ h.trans h₀.symm) ⁻¹' W) :=
      hWo.preimage (hcomp.comp (continuous_id.prodMk continuous_const))
    refine Filter.mem_of_superset (hpre_o.mem_nhds ?_) ?_
    · change h₀.trans h₀.symm ∈ W
      simpa [Homeomorph.self_trans_symm] using hreflW
    · intro h hh x hxK
      have h1 := hWmap (h.trans h₀.symm) hh ⟨x, hxK, rfl⟩
      change (h.trans h₀.symm).symm (h₀.symm x) ∈ U at h1
      simpa [Homeomorph.symm_trans_apply] using h1
  exact { continuous_comp := hcomp, continuous_symm := hsymm }

/-! ### 2. High-yield operator transfers -/

/-- `ClosedExtension X` is finite iff `X` is finite. -/
theorem closedExtension_finite_iff {X : Type u} :
    Finite (ClosedExtension X) ↔ Finite X := by
  let e : ClosedExtension X ≃ Option X :=
    { toFun := fun z ↦ ClosedExtension.rec none some z
      invFun := fun o ↦ Option.rec ClosedExtension.point ClosedExtension.some o
      left_inv := fun z ↦ by cases z <;> rfl
      right_inv := fun o ↦ by cases o <;> rfl }
  exact ⟨fun _ ↦ Finite.of_injective ClosedExtension.some ClosedExtension.some_injective,
    fun _ ↦ Finite.of_equiv (Option X) e.symm⟩

/-- `OpenExtension X` is finite iff `X` is finite. -/
theorem openExtension_finite_iff {X : Type u} :
    Finite (OpenExtension X) ↔ Finite X := by
  let e : OpenExtension X ≃ Option X :=
    { toFun := fun z ↦ OpenExtension.rec none some z
      invFun := fun o ↦ Option.rec OpenExtension.point OpenExtension.some o
      left_inv := fun z ↦ by cases z <;> rfl
      right_inv := fun o ↦ by cases o <;> rfl }
  exact ⟨fun _ ↦ Finite.of_injective OpenExtension.some OpenExtension.some_injective,
    fun _ ↦ Finite.of_equiv (Option X) e.symm⟩

/-- For any `X`, `CompactOpenHomeoGroup (ClosedExtension X) ↔ CompactOpenHomeoGroup X`. -/
theorem closedExtension_compactOpenHomeoGroup_iff {X : Type u} [TopologicalSpace X] :
    CompactOpenHomeoGroup (ClosedExtension X) ↔ CompactOpenHomeoGroup X := by
  let _ : TopologicalSpace (ClosedExtension X ≃ₜ ClosedExtension X) :=
    compactOpenHomeoTopology (ClosedExtension X)
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let e : (ClosedExtension X ≃ₜ ClosedExtension X) ≃ (X ≃ₜ X) := closedExtensionHomeoEquiv
  have he_apply : ∀ (h : ClosedExtension X ≃ₜ ClosedExtension X) (x : X),
      ClosedExtension.some (e h x) = h (ClosedExtension.some x) := fun h x ↦
    congrArg (fun k : ClosedExtension X ≃ₜ ClosedExtension X ↦ k (ClosedExtension.some x))
      (e.symm_apply_apply h)
  have hcont_to : Continuous e := by
    rw [continuous_induced_rng]
    change Continuous (fun h : ClosedExtension X ≃ₜ ClosedExtension X ↦ (e h).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    have hUo' : IsOpen (insert ClosedExtension.point (ClosedExtension.some '' U) :
        Set (ClosedExtension X)) := by
      refine ClosedExtension.isOpen_iff.2 ⟨?_, fun _ ↦ mem_insert _ _⟩
      have hpre : ClosedExtension.some ⁻¹'
          (insert ClosedExtension.point (ClosedExtension.some '' U) : Set (ClosedExtension X)) =
          U := by
        ext x
        simp only [mem_preimage, mem_insert_iff, mem_image, ClosedExtension.some_ne_point,
          false_or]
        exact ⟨fun ⟨a, ha, hax⟩ ↦ ClosedExtension.some_injective hax ▸ ha, fun hx ↦ ⟨x, hx, rfl⟩⟩
      rwa [hpre]
    have heq : (fun h : ClosedExtension X ≃ₜ ClosedExtension X ↦ (e h).toContinuousMap) ⁻¹'
        {f : C(X, X) | MapsTo f K U} =
        Homeomorph.toContinuousMap ⁻¹'
          {g : C(ClosedExtension X, ClosedExtension X) |
            MapsTo g (ClosedExtension.some '' K)
              (insert ClosedExtension.point (ClosedExtension.some '' U))} := by
      ext h
      simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hh _ ⟨x, hxK, rfl⟩
        right
        exact ⟨e h x, hh hxK, he_apply h x⟩
      · intro hh x hxK
        rcases hh ⟨x, hxK, rfl⟩ with hp | ⟨y, hyU, hy⟩
        · exact False.elim (ClosedExtension.some_ne_point (e h x) ((he_apply h x).trans hp))
        · exact ClosedExtension.some_injective ((he_apply h x).trans hy.symm) ▸ hyU
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo
      (hKc.image ClosedExtension.isClosedEmbedding_some.continuous) hUo').preimage
      continuous_induced_dom
  have hcont_inv : Continuous e.symm := by
    rw [continuous_induced_rng]
    change Continuous (fun f : X ≃ₜ X ↦ (e.symm f).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    by_cases hU : U = ∅
    · subst hU
      by_cases hK : K = ∅
      · subst hK
        have huniv : (fun f : X ≃ₜ X ↦ (e.symm f).toContinuousMap) ⁻¹'
            {g : C(ClosedExtension X, ClosedExtension X) | MapsTo g ∅ ∅} = univ := by
          ext f; simp [MapsTo]
        rw [huniv]; exact isOpen_univ
      · obtain ⟨z, hz⟩ := Set.ne_empty_iff_nonempty.1 hK
        have hemp : (fun f : X ≃ₜ X ↦ (e.symm f).toContinuousMap) ⁻¹'
            {g : C(ClosedExtension X, ClosedExtension X) | MapsTo g K ∅} = ∅ := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, mem_empty_iff_false, iff_false,
            not_forall]
          exact ⟨z, hz, fun h ↦ h⟩
        rw [hemp]; exact isOpen_empty
    · have hU_ne : U.Nonempty := Set.ne_empty_iff_nonempty.1 hU
      obtain ⟨hU₀o, hptU⟩ := ClosedExtension.isOpen_iff.1 hUo
      have hpt : ClosedExtension.point ∈ U := hptU hU_ne
      have hK₀c : IsCompact (ClosedExtension.some ⁻¹' K) :=
        ClosedExtension.isClosedEmbedding_some.isCompact_preimage hKc
      have heq : (fun f : X ≃ₜ X ↦ (e.symm f).toContinuousMap) ⁻¹'
          {g : C(ClosedExtension X, ClosedExtension X) | MapsTo g K U} =
          Homeomorph.toContinuousMap ⁻¹'
            {f : C(X, X) | MapsTo f (ClosedExtension.some ⁻¹' K) (ClosedExtension.some ⁻¹' U)} := by
        ext f
        simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
        constructor
        · intro hf x hx
          exact hf hx
        · intro hf z hz
          cases z with
          | point => exact hpt
          | coe x => exact hf hz
      rw [heq]
      exact (ContinuousMap.isOpen_setOfPred_mapsTo hK₀c hU₀o).preimage continuous_induced_dom
  have he_trans : ∀ a b : ClosedExtension X ≃ₜ ClosedExtension X,
      e (a.trans b) = (e a).trans (e b) := fun a b ↦ by
    apply e.symm.injective
    rw [e.symm_apply_apply]
    change a.trans b = closedExtensionLift ((e a).trans (e b))
    rw [closedExtensionLift_trans]
    exact congrArg₂ Homeomorph.trans (e.symm_apply_apply a).symm (e.symm_apply_apply b).symm
  have he_symm_op : ∀ a : ClosedExtension X ≃ₜ ClosedExtension X,
      e a.symm = (e a).symm := fun a ↦ by
    ext x
    apply ClosedExtension.some_injective
    rw [he_apply]
    have h1 := he_apply a ((e a).symm x)
    rw [Homeomorph.apply_symm_apply] at h1
    exact a.symm_apply_eq.2 h1
  constructor
  · intro hco
    refine ⟨?_, ?_⟩
    · have h1 : (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
          e ∘ (fun q : (ClosedExtension X ≃ₜ ClosedExtension X) ×
            (ClosedExtension X ≃ₜ ClosedExtension X) ↦ q.1.trans q.2) ∘
            (fun p ↦ (e.symm p.1, e.symm p.2)) := by
        ext ⟨a, b⟩ x; simp [he_trans]
      rw [h1]
      exact hcont_to.comp (hco.continuous_comp.comp
        ((hcont_inv.comp continuous_fst).prodMk (hcont_inv.comp continuous_snd)))
    · have h1 : (fun f : X ≃ₜ X ↦ f.symm) = e ∘ (fun g ↦ g.symm) ∘ e.symm := by
        ext f x; simp [he_symm_op]
      rw [h1]
      exact hcont_to.comp (hco.continuous_symm.comp hcont_inv)
  · intro hco
    refine ⟨?_, ?_⟩
    · have h1 : (fun q : (ClosedExtension X ≃ₜ ClosedExtension X) ×
          (ClosedExtension X ≃ₜ ClosedExtension X) ↦ q.1.trans q.2) =
          e.symm ∘ (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) ∘
            (fun q ↦ (e q.1, e q.2)) := by
        ext ⟨a, b⟩ z
        simp only [comp_apply, ← he_trans, Equiv.symm_apply_apply]
      rw [h1]
      exact hcont_inv.comp (hco.continuous_comp.comp
        ((hcont_to.comp continuous_fst).prodMk (hcont_to.comp continuous_snd)))
    · have h1 : (fun g : ClosedExtension X ≃ₜ ClosedExtension X ↦ g.symm) =
          e.symm ∘ (fun f ↦ f.symm) ∘ e := by
        ext g z
        simp only [comp_apply, ← he_symm_op, Equiv.symm_apply_apply]
      rw [h1]
      exact hcont_inv.comp (hco.continuous_symm.comp hcont_to)

/-- For any `X`, `CompactOpenHomeoGroup (OpenExtension X) ↔ CompactOpenHomeoGroup X`. -/
theorem openExtension_compactOpenHomeoGroup_iff {X : Type u} [TopologicalSpace X] :
    CompactOpenHomeoGroup (OpenExtension X) ↔ CompactOpenHomeoGroup X := by
  let _ : TopologicalSpace (OpenExtension X ≃ₜ OpenExtension X) :=
    compactOpenHomeoTopology (OpenExtension X)
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let e : (OpenExtension X ≃ₜ OpenExtension X) ≃ (X ≃ₜ X) := openExtensionHomeoEquiv
  have he_apply : ∀ (h : OpenExtension X ≃ₜ OpenExtension X) (x : X),
      OpenExtension.some (e h x) = h (OpenExtension.some x) := fun h x ↦
    congrArg (fun k : OpenExtension X ≃ₜ OpenExtension X ↦ k (OpenExtension.some x))
      (e.symm_apply_apply h)
  have hcont_to : Continuous e := by
    rw [continuous_induced_rng]
    change Continuous (fun h : OpenExtension X ≃ₜ OpenExtension X ↦ (e h).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    have hUo' : IsOpen (OpenExtension.some '' U : Set (OpenExtension X)) :=
      OpenExtension.isOpenEmbedding_some.isOpenMap U hUo
    have heq : (fun h : OpenExtension X ≃ₜ OpenExtension X ↦ (e h).toContinuousMap) ⁻¹'
        {f : C(X, X) | MapsTo f K U} =
        Homeomorph.toContinuousMap ⁻¹'
          {g : C(OpenExtension X, OpenExtension X) |
            MapsTo g (OpenExtension.some '' K) (OpenExtension.some '' U)} := by
      ext h
      simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hh _ ⟨x, hxK, rfl⟩
        exact ⟨e h x, hh hxK, he_apply h x⟩
      · intro hh x hxK
        obtain ⟨y, hyU, hy⟩ := hh ⟨x, hxK, rfl⟩
        exact OpenExtension.some_injective ((he_apply h x).trans hy.symm) ▸ hyU
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo
      (hKc.image OpenExtension.isOpenEmbedding_some.continuous) hUo').preimage
      continuous_induced_dom
  have hcont_inv : Continuous e.symm := by
    rw [continuous_induced_rng]
    change Continuous (fun f : X ≃ₜ X ↦ (e.symm f).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    by_cases hptU : OpenExtension.point ∈ U
    · have hunivU : U = univ := (OpenExtension.isOpen_iff.1 hUo).2 hptU
      subst hunivU
      have huniv : (fun f : X ≃ₜ X ↦ (e.symm f).toContinuousMap) ⁻¹'
          {g : C(OpenExtension X, OpenExtension X) | MapsTo g K univ} = univ := by
        ext f; simp [MapsTo]
      rw [huniv]; exact isOpen_univ
    · by_cases hptK : OpenExtension.point ∈ K
      · have hemp : (fun f : X ≃ₜ X ↦ (e.symm f).toContinuousMap) ⁻¹'
            {g : C(OpenExtension X, OpenExtension X) | MapsTo g K U} = ∅ := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, mem_empty_iff_false, iff_false,
            not_forall]
          exact ⟨OpenExtension.point, hptK, fun hmem ↦ hptU hmem⟩
        rw [hemp]; exact isOpen_empty
      · have hKsub : K = OpenExtension.some '' (OpenExtension.some ⁻¹' K) := by
          ext z
          cases z with
          | point => simp [hptK]
          | coe x => simp [OpenExtension.some_injective.eq_iff]
        have hK₀c : IsCompact (OpenExtension.some ⁻¹' K) := by
          have hKc' : IsCompact (OpenExtension.some '' (OpenExtension.some ⁻¹' K)) := hKsub ▸ hKc
          exact OpenExtension.isOpenEmbedding_some.isInducing.isCompact_iff.2 hKc'
        have hU₀o : IsOpen (OpenExtension.some ⁻¹' U) := (OpenExtension.isOpen_iff.1 hUo).1
        have heq : (fun f : X ≃ₜ X ↦ (e.symm f).toContinuousMap) ⁻¹'
            {g : C(OpenExtension X, OpenExtension X) | MapsTo g K U} =
            Homeomorph.toContinuousMap ⁻¹'
              {f : C(X, X) | MapsTo f (OpenExtension.some ⁻¹' K) (OpenExtension.some ⁻¹' U)} := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
          constructor
          · intro hf x hx
            exact hf hx
          · intro hf z hz
            cases z with
            | point => exact False.elim (hptK hz)
            | coe x => exact hf hz
        rw [heq]
        exact (ContinuousMap.isOpen_setOfPred_mapsTo hK₀c hU₀o).preimage continuous_induced_dom
  have he_trans : ∀ a b : OpenExtension X ≃ₜ OpenExtension X,
      e (a.trans b) = (e a).trans (e b) := fun a b ↦ by
    apply e.symm.injective
    rw [e.symm_apply_apply]
    change a.trans b = openExtensionLift ((e a).trans (e b))
    rw [openExtensionLift_trans]
    exact congrArg₂ Homeomorph.trans (e.symm_apply_apply a).symm (e.symm_apply_apply b).symm
  have he_symm_op : ∀ a : OpenExtension X ≃ₜ OpenExtension X, e a.symm = (e a).symm := fun a ↦ by
    ext x
    apply OpenExtension.some_injective
    rw [he_apply]
    have h1 := he_apply a ((e a).symm x)
    rw [Homeomorph.apply_symm_apply] at h1
    exact a.symm_apply_eq.2 h1
  constructor
  · intro hco
    refine ⟨?_, ?_⟩
    · have h1 : (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
          e ∘ (fun q : (OpenExtension X ≃ₜ OpenExtension X) ×
            (OpenExtension X ≃ₜ OpenExtension X) ↦ q.1.trans q.2) ∘
            (fun p ↦ (e.symm p.1, e.symm p.2)) := by
        ext ⟨a, b⟩ x; simp [he_trans]
      rw [h1]
      exact hcont_to.comp (hco.continuous_comp.comp
        ((hcont_inv.comp continuous_fst).prodMk (hcont_inv.comp continuous_snd)))
    · have h1 : (fun f : X ≃ₜ X ↦ f.symm) = e ∘ (fun g ↦ g.symm) ∘ e.symm := by
        ext f x; simp [he_symm_op]
      rw [h1]
      exact hcont_to.comp (hco.continuous_symm.comp hcont_inv)
  · intro hco
    refine ⟨?_, ?_⟩
    · have h1 : (fun q : (OpenExtension X ≃ₜ OpenExtension X) ×
          (OpenExtension X ≃ₜ OpenExtension X) ↦ q.1.trans q.2) =
          e.symm ∘ (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) ∘
            (fun q ↦ (e q.1, e q.2)) := by
        ext ⟨a, b⟩ z
        simp only [comp_apply, ← he_trans, Equiv.symm_apply_apply]
      rw [h1]
      exact hcont_inv.comp (hco.continuous_comp.comp
        ((hcont_to.comp continuous_fst).prodMk (hcont_to.comp continuous_snd)))
    · have h1 : (fun g : OpenExtension X ≃ₜ OpenExtension X ↦ g.symm) =
          e.symm ∘ (fun f ↦ f.symm) ∘ e := by
        ext g z
        simp only [comp_apply, ← he_symm_op, Equiv.symm_apply_apply]
      rw [h1]
      exact hcont_inv.comp (hco.continuous_symm.comp hcont_to)

/-- The closed extension of any nonempty space is not countable dense homogeneous. -/
theorem closedExtension_not_cdh {X : Type u} [TopologicalSpace X] [Nonempty X] :
    ¬CountableDenseHomogeneousSpace (ClosedExtension X) := by
  intro hcdh
  obtain ⟨x⟩ := ‹Nonempty X›
  have hD₁d : Dense ({ClosedExtension.point} : Set (ClosedExtension X)) := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    exact ⟨ClosedExtension.point, (ClosedExtension.isOpen_iff.1 hUo).2 hUne, rfl⟩
  let D₂ : Set (ClosedExtension X) := {ClosedExtension.point, ClosedExtension.some x}
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out {ClosedExtension.point} D₂
    (Set.countable_singleton _) hD₁d
    ((Set.countable_singleton _).insert _)
    (hD₁d.mono fun z hz ↦ Or.inl hz)
  have hm1 : ClosedExtension.point ∈ h '' {ClosedExtension.point} := hh.symm ▸ Or.inl rfl
  have hm2 : ClosedExtension.some x ∈ h '' {ClosedExtension.point} := hh.symm ▸ Or.inr rfl
  obtain ⟨_, rfl, h1⟩ := hm1
  obtain ⟨_, rfl, h2⟩ := hm2
  exact ClosedExtension.point_ne_some x (h1.symm.trans h2)

/-- The open extension of any nonempty separable space is not countable dense homogeneous. -/
theorem openExtension_not_cdh {X : Type u} [TopologicalSpace X] [SeparableSpace X] [Nonempty X] :
    ¬CountableDenseHomogeneousSpace (OpenExtension X) := by
  intro hcdh
  obtain ⟨D₀, hD₀c, hD₀d⟩ := SeparableSpace.exists_countable_dense (α := X)
  let D₁ : Set (OpenExtension X) := OpenExtension.some '' D₀
  let D₂ : Set (OpenExtension X) := insert OpenExtension.point D₁
  have hD₁d : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    by_cases hpt : OpenExtension.point ∈ U
    · have huniv : U = univ := (OpenExtension.isOpen_iff.1 hUo).2 hpt
      obtain ⟨x⟩ := ‹Nonempty X›
      obtain ⟨y, _, hyD₀⟩ := dense_iff_inter_open.1 hD₀d univ isOpen_univ ⟨x, mem_univ x⟩
      exact ⟨OpenExtension.some y, huniv ▸ mem_univ _, ⟨y, hyD₀, rfl⟩⟩
    · have hU₀ne : (OpenExtension.some ⁻¹' U).Nonempty := by
        obtain ⟨z, hz⟩ := hUne
        cases z with
        | point => exact False.elim (hpt hz)
        | coe x => exact ⟨x, hz⟩
      obtain ⟨x, hxU₀, hxD₀⟩ := dense_iff_inter_open.1 hD₀d (OpenExtension.some ⁻¹' U)
        (OpenExtension.isOpen_iff.1 hUo).1 hU₀ne
      exact ⟨OpenExtension.some x, hxU₀, ⟨x, hxD₀, rfl⟩⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D₁ D₂
    (hD₀c.image _) hD₁d ((hD₀c.image _).insert _) (hD₁d.mono (subset_insert _ _))
  have hmem : (OpenExtension.point : OpenExtension X) ∈ h '' D₁ := hh.symm ▸ mem_insert _ _
  obtain ⟨z, ⟨x, _, rfl⟩, hz⟩ := hmem
  have hfix := openExtension_fixes_point h
  exact OpenExtension.some_ne_point x (h.injective (hz.trans hfix.symm))

/-- Strongly locally homogeneous spaces are closed under disjoint sums. -/
theorem sum_slh {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    [StronglyLocallyHomogeneousSpace X] [StronglyLocallyHomogeneousSpace Y] :
    StronglyLocallyHomogeneousSpace (X ⊕ Y) := by
  refine ⟨fun z W hWo hzW ↦ ?_⟩
  cases z with
  | inl x =>
    obtain ⟨U, hUo, hxU, hUW, hact⟩ :=
      StronglyLocallyHomogeneousSpace.out x (Sum.inl ⁻¹' W) (hWo.preimage continuous_inl) hzW
    refine ⟨Sum.inl '' U, IsOpenEmbedding.inl.isOpenMap U hUo, ⟨x, hxU, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨a, haU, rfl⟩; exact hUW haU
    · rintro _ ⟨a, haU, rfl⟩ _ ⟨b, hbU, rfl⟩
      obtain ⟨f, hfa, hsupp⟩ := hact a haU b hbU
      refine ⟨Homeomorph.sumCongr f (Homeomorph.refl Y), congrArg Sum.inl hfa, fun w hw ↦ ?_⟩
      cases w with
      | inl c =>
        have hcU : c ∉ U := fun hc ↦ hw ⟨c, hc, rfl⟩
        exact congrArg Sum.inl (hsupp c hcU)
      | inr d => rfl
  | inr y =>
    obtain ⟨U, hUo, hyU, hUW, hact⟩ :=
      StronglyLocallyHomogeneousSpace.out y (Sum.inr ⁻¹' W) (hWo.preimage continuous_inr) hzW
    refine ⟨Sum.inr '' U, IsOpenEmbedding.inr.isOpenMap U hUo, ⟨y, hyU, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨a, haU, rfl⟩; exact hUW haU
    · rintro _ ⟨a, haU, rfl⟩ _ ⟨b, hbU, rfl⟩
      obtain ⟨g, hga, hsupp⟩ := hact a haU b hbU
      refine ⟨Homeomorph.sumCongr (Homeomorph.refl X) g, congrArg Sum.inr hga, fun w hw ↦ ?_⟩
      cases w with
      | inl c => rfl
      | inr d =>
        have hdU : d ∉ U := fun hd ↦ hw ⟨d, hd, rfl⟩
        exact congrArg Sum.inr (hsupp d hdU)

/-- If `X` is homogeneous but not uniquely homogeneous and `Y` is nonempty, then `X × Y` is not
uniquely homogeneous. -/
theorem prod_not_uniquelyHomogeneous_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [HomogeneousSpace X] [Nonempty Y]
    (h : ¬UniquelyHomogeneousSpace X) : ¬UniquelyHomogeneousSpace (X × Y) := by
  intro huh
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have hex : ∃ (x : X) (f : X ≃ₜ X), f x = x ∧ f ≠ Homeomorph.refl X := by
    by_contra hno
    push Not at hno
    apply h
    refine ⟨fun a b ↦ ?_⟩
    obtain ⟨f, hfa⟩ := HomogeneousSpace.out a b
    refine ⟨f, hfa, fun g hga ↦ ?_⟩
    have hfix : (f.trans g.symm) a = a := by
      change g.symm (f a) = a
      rw [hfa, ← hga, g.symm_apply_apply]
    have heq := hno a (f.trans g.symm) hfix
    ext z
    have hz : g.symm (f z) = z := congrArg (fun k : X ≃ₜ X ↦ k z) heq
    exact (g.symm_apply_eq.1 hz).symm
  obtain ⟨x, f, hfx, hfne⟩ := hex
  have hne_prod : f.prodCongr (Homeomorph.refl Y) ≠ Homeomorph.refl (X × Y) := fun heq ↦ by
    apply hfne
    ext z
    exact congrArg Prod.fst (congrArg (fun k : (X × Y) ≃ₜ (X × Y) ↦ k (z, y₀)) heq)
  obtain ⟨_, _, huniq⟩ := UniquelyHomogeneousSpace.out (x, y₀) (x, y₀)
  have h1 := huniq (f.prodCongr (Homeomorph.refl Y)) (by simp [hfx])
  have h2 := huniq (Homeomorph.refl (X × Y)) rfl
  exact hne_prod (h1.trans h2.symm)

/-- Symmetric version of `prod_not_uniquelyHomogeneous_left`. -/
theorem prod_not_uniquelyHomogeneous_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [HomogeneousSpace Y]
    (h : ¬UniquelyHomogeneousSpace Y) : ¬UniquelyHomogeneousSpace (X × Y) := by
  rw [Homeomorph.uniquelyHomogeneousSpace_iff (Homeomorph.prodComm X Y)]
  exact prod_not_uniquelyHomogeneous_left h

/-- The product of a discrete space with a strongly locally homogeneous space is strongly locally
homogeneous. -/
theorem prod_slh_of_discrete_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [DiscreteTopology X] [StronglyLocallyHomogeneousSpace Y] :
    StronglyLocallyHomogeneousSpace (X × Y) := by
  classical
  refine ⟨fun ⟨x, y⟩ W hWo hxyW ↦ ?_⟩
  let Wy : Set Y := {b | (x, b) ∈ W}
  have hWyo : IsOpen Wy := hWo.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨U, hUo, hyU, hUW, hact⟩ := StronglyLocallyHomogeneousSpace.out y Wy hWyo hxyW
  refine ⟨{x} ×ˢ U, (isOpen_discrete _).prod hUo, ⟨rfl, hyU⟩, ?_, ?_⟩
  · rintro ⟨a, b⟩ ⟨ha, hbU⟩
    rw [mem_singleton_iff] at ha
    dsimp only at ha hbU
    subst a
    exact hUW hbU
  · rintro ⟨a₁, a⟩ ⟨ha₁, haU⟩ ⟨b₁, b⟩ ⟨hb₁, hbU⟩
    rw [mem_singleton_iff] at ha₁ hb₁
    dsimp only at ha₁ haU hb₁ hbU
    subst a₁
    subst b₁
    obtain ⟨g, hga, hsupp⟩ := hact a haU b hbU
    let f : (X × Y) ≃ₜ (X × Y) :=
      { toEquiv :=
          { toFun := fun p ↦ if p.1 = x then (p.1, g p.2) else p
            invFun := fun p ↦ if p.1 = x then (p.1, g.symm p.2) else p
            left_inv := fun ⟨a', b'⟩ ↦ by by_cases ha : a' = x <;> simp [ha]
            right_inv := fun ⟨a', b'⟩ ↦ by by_cases ha : a' = x <;> simp [ha] }
        continuous_toFun := by
          rw [continuous_def]
          intro V hVo
          have heq : (fun p : X × Y ↦ if p.1 = x then (p.1, g p.2) else p) ⁻¹' V =
              (({x} ×ˢ (univ : Set Y)) ∩ ((fun p : X × Y ↦ (p.1, g p.2)) ⁻¹' V)) ∪
                (({x}ᶜ ×ˢ (univ : Set Y)) ∩ V) := by
            ext ⟨a', b'⟩
            by_cases ha : a' = x <;> simp [ha]
          rw [heq]
          exact (((isOpen_discrete _).prod isOpen_univ).inter
            (hVo.preimage (continuous_fst.prodMk (g.continuous.comp continuous_snd)))).union
            (((isOpen_discrete _).prod isOpen_univ).inter hVo)
        continuous_invFun := by
          rw [continuous_def]
          intro V hVo
          have heq : (fun p : X × Y ↦ if p.1 = x then (p.1, g.symm p.2) else p) ⁻¹' V =
              (({x} ×ˢ (univ : Set Y)) ∩ ((fun p : X × Y ↦ (p.1, g.symm p.2)) ⁻¹' V)) ∪
                (({x}ᶜ ×ˢ (univ : Set Y)) ∩ V) := by
            ext ⟨a', b'⟩
            by_cases ha : a' = x <;> simp [ha]
          rw [heq]
          exact (((isOpen_discrete _).prod isOpen_univ).inter
            (hVo.preimage (continuous_fst.prodMk (g.symm.continuous.comp continuous_snd)))).union
            (((isOpen_discrete _).prod isOpen_univ).inter hVo) }
    refine ⟨f, ?_, fun ⟨a', b'⟩ hab ↦ ?_⟩
    · change (if x = x then (x, g a) else (x, a)) = (x, b)
      simp [hga]
    · change (if a' = x then (a', g b') else (a', b')) = (a', b')
      by_cases ha : a' = x
      · subst ha
        have hbU : b' ∉ U := fun hb ↦ hab ⟨rfl, hb⟩
        simp [hsupp b' hbU]
      · simp [ha]

/-- Symmetric version of `prod_slh_of_discrete_left`. -/
theorem prod_slh_of_discrete_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [StronglyLocallyHomogeneousSpace X] [DiscreteTopology Y] :
    StronglyLocallyHomogeneousSpace (X × Y) := by
  rw [Homeomorph.stronglyLocallyHomogeneousSpace_iff (Homeomorph.prodComm X Y)]
  exact prod_slh_of_discrete_left

/-- If `X` is discrete and `Y` has no isolated points, then every autohomeomorphism of `X ⊕ Y`
preserves `range Sum.inl` (the set of isolated points). -/
theorem sum_preserves_inl_of_discrete_noIso {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [DiscreteTopology X] (hno : ¬HasIsolatedPoint Y) :
    ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl := by
  have hmap : ∀ (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) (x : X), h (Sum.inl x) ∈ range Sum.inl := fun h x ↦ by
    cases hx : h (Sum.inl x) with
    | inl x' => exact ⟨x', rfl⟩
    | inr y =>
      exfalso
      apply hno
      refine ⟨y, ?_⟩
      have hsing : IsOpen ({Sum.inl x} : Set (X ⊕ Y)) := by
        have : ({Sum.inl x} : Set (X ⊕ Y)) = Sum.inl '' {x} := by ext z; cases z <;> simp
        rw [this]
        exact IsOpenEmbedding.inl.isOpenMap _ (isOpen_discrete _)
      have himg : IsOpen ({Sum.inr y} : Set (X ⊕ Y)) := by
        have : ({Sum.inr y} : Set (X ⊕ Y)) = h '' {Sum.inl x} := by
          ext z
          simp only [mem_singleton_iff, mem_image, exists_eq_left]
          rw [hx]
          exact eq_comm
        rw [this]
        exact h.isOpenMap _ hsing
      have hpre : ({y} : Set Y) = (Sum.inr : Y → X ⊕ Y) ⁻¹' {Sum.inr y} := by ext b; simp
      rw [hpre]
      exact himg.preimage continuous_inr
  intro h
  ext z
  constructor
  · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
    exact hmap h x
  · rintro ⟨x, rfl⟩
    obtain ⟨x', hx'⟩ := hmap h.symm x
    exact ⟨Sum.inl x', ⟨x', rfl⟩, by rw [hx', h.apply_symm_apply]⟩

/-- Symmetric version: if `X` has no isolated points and `Y` is discrete, then every
autohomeomorphism of `X ⊕ Y` preserves `range Sum.inl`. -/
theorem sum_preserves_inl_of_noIso_discrete {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hno : ¬HasIsolatedPoint X) [DiscreteTopology Y] :
    ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl := by
  let sw : (X ⊕ Y) ≃ₜ (Y ⊕ X) := Homeomorph.sumComm X Y
  have hmap : ∀ (k : (X ⊕ Y) ≃ₜ (X ⊕ Y)) (y : Y), k (Sum.inr y) ∈ range Sum.inr := fun k y ↦ by
    have h1 := sum_preserves_inl_of_discrete_noIso hno (sw.symm.trans (k.trans sw))
    have hm : (sw.symm.trans (k.trans sw)) (Sum.inl y) ∈ range (Sum.inl : Y → Y ⊕ X) := by
      rw [← h1]
      exact ⟨Sum.inl y, ⟨y, rfl⟩, rfl⟩
    obtain ⟨y', hy'⟩ := hm
    have h2 : k (Sum.inr y) = Sum.inr y' := by
      have := congrArg sw.symm hy'
      simpa [sw] using this.symm
    exact ⟨y', h2.symm⟩
  intro h
  ext z
  constructor
  · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
    cases hx : h (Sum.inl x) with
    | inl x' => exact ⟨x', rfl⟩
    | inr y =>
      exfalso
      obtain ⟨y', hy'⟩ := hmap h.symm y
      have h1 : h.symm (Sum.inr y) = Sum.inl x := h.symm_apply_eq.2 hx.symm
      rw [h1] at hy'
      exact Sum.inr_ne_inl hy'
  · rintro ⟨x, rfl⟩
    cases hx : h.symm (Sum.inl x) with
    | inl x' => exact ⟨Sum.inl x', ⟨x', rfl⟩, by rw [← hx, h.apply_symm_apply]⟩
    | inr y =>
      exfalso
      obtain ⟨y', hy'⟩ := hmap h y
      have h1 : h (Sum.inr y) = Sum.inl x := by rw [← hx, h.apply_symm_apply]
      rw [h1] at hy'
      exact Sum.inr_ne_inl hy'

/-! ### 3. Landmark space evaluations -/

/-- Baire space `ℕ → ℕ` has an infinite-order autohomeomorphism (shifting coordinate 0 via
`ℕ ≃ ℤ`), so its homeomorphism group is not torsion. -/
theorem baire_not_torsion : ¬TorsionHomeomorphismGroup (ℕ → ℕ) := by
  intro htor
  let e : ℕ ≃ ℤ := Equiv.intEquivNat.symm
  let shift0 : ℕ ≃ ℕ := e.trans ((Equiv.addRight (1 : ℤ)).trans e.symm)
  let h : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) :=
    { toEquiv :=
        { toFun := fun f n ↦ if n = 0 then shift0 (f 0) else f n
          invFun := fun f n ↦ if n = 0 then shift0.symm (f 0) else f n
          left_inv := fun f ↦ by ext n; by_cases hn : n = 0 <;> simp [hn]
          right_inv := fun f ↦ by ext n; by_cases hn : n = 0 <;> simp [hn] }
      continuous_toFun := continuous_pi fun n ↦ by
        by_cases hn : n = 0
        · subst hn
          simp only [↓reduceIte]
          exact (continuous_of_discreteTopology (f := shift0)).comp (continuous_apply 0)
        · simpa only [hn, ↓reduceIte] using continuous_apply n
      continuous_invFun := continuous_pi fun n ↦ by
        by_cases hn : n = 0
        · subst hn
          simp only [↓reduceIte]
          exact (continuous_of_discreteTopology (f := shift0.symm)).comp (continuous_apply 0)
        · simpa only [hn, ↓reduceIte] using continuous_apply n }
  obtain ⟨k, hk, hiter⟩ := TorsionHomeomorphismGroup.out h
  let f₀ : ℕ → ℕ := fun _ ↦ e.symm 0
  have hpow : ∀ m : ℕ, e (((h : (ℕ → ℕ) → (ℕ → ℕ))^[m] f₀) 0) = (m : ℤ) := by
    intro m
    induction m with
    | zero => simp [f₀]
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      change e (shift0 (((h : _)^[m] f₀) 0)) = (m + 1 : ℕ)
      simp only [shift0, Equiv.trans_apply, Equiv.coe_addRight, Equiv.apply_symm_apply, ih]
      push_cast
      rfl
  have h0 := congrArg (fun g : ℕ → ℕ ↦ e (g 0)) (congrFun hiter f₀)
  rw [hpow k] at h0
  simp only [id_eq, f₀, Equiv.apply_symm_apply] at h0
  omega

/-- Cantor space `ℕ → Bool` has an infinite-order shift autohomeomorphism (shifting coordinates via
`ℕ ≃ ℤ`), so its homeomorphism group is not torsion. -/
theorem cantor_not_torsion : ¬TorsionHomeomorphismGroup (ℕ → Bool) := by
  intro htor
  let e : ℕ ≃ ℤ := Equiv.intEquivNat.symm
  let σ : ℕ ≃ ℕ := e.trans ((Equiv.addRight (1 : ℤ)).trans e.symm)
  let h : (ℕ → Bool) ≃ₜ (ℕ → Bool) :=
    { toEquiv :=
        { toFun := fun f n ↦ f (σ.symm n)
          invFun := fun f n ↦ f (σ n)
          left_inv := fun f ↦ by ext n; simp
          right_inv := fun f ↦ by ext n; simp }
      continuous_toFun := continuous_pi fun n ↦ continuous_apply (σ.symm n)
      continuous_invFun := continuous_pi fun n ↦ continuous_apply (σ n) }
  obtain ⟨k, hk, hiter⟩ := TorsionHomeomorphismGroup.out h
  let x₀ : ℕ → Bool := fun n ↦ decide (e n = 0)
  have hpow : ∀ (m : ℕ) (n : ℕ), ((h : (ℕ → Bool) → (ℕ → Bool))^[m] x₀) n =
      decide (e n = (m : ℤ)) := by
    intro m
    induction m with
    | zero => intro n; simp [x₀]
    | succ m ih =>
      intro n
      rw [Function.iterate_succ_apply']
      change ((h : _)^[m] x₀) (σ.symm n) = decide (e n = (m + 1 : ℕ))
      rw [ih (σ.symm n)]
      have hsymm : e (σ.symm n) = e n - 1 := by
        simp [σ, sub_eq_add_neg]
      rw [hsymm]
      simp only [decide_eq_decide]
      omega
  have h0 := congrFun (congrFun hiter x₀) (e.symm 0)
  rw [hpow k (e.symm 0)] at h0
  simp only [id_eq, x₀, Equiv.apply_symm_apply, decide_true] at h0
  have h1 : (0 : ℤ) = (k : ℤ) := of_decide_eq_true h0
  omega

/-- The discrete real line `WithDiscreteTopology ℝ` admits a topological group structure. -/
theorem discreteReals_admitsGroup : AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := by
  let e : WithDiscreteTopology ℝ ≃ Multiplicative ℝ :=
    { toFun := fun x ↦ Multiplicative.ofAdd (WithTopology.ofTopology x)
      invFun := fun y ↦ WithTopology.toTopology ⊥ (Multiplicative.toAdd y)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  let _ : Group (WithDiscreteTopology ℝ) := e.group
  exact ⟨inferInstance,
    { continuous_mul := continuous_of_discreteTopology
      continuous_inv := continuous_of_discreteTopology }⟩

/-- The dyadic solenoid is not uniquely homogeneous: group inversion `g ↦ g⁻¹` fixes the identity
element and does not fix an element of infinite order. -/
theorem dyadicSolenoid_not_uniquelyHomogeneous :
    ¬UniquelyHomogeneousSpace DyadicSolenoid.Space := by
  intro huh
  let invH : DyadicSolenoid.Space ≃ₜ DyadicSolenoid.Space := Homeomorph.inv DyadicSolenoid.Space
  have hfix : invH 1 = 1 := inv_one
  obtain ⟨_, _, huniq⟩ := UniquelyHomogeneousSpace.out (1 : DyadicSolenoid.Space) 1
  have heq : invH = Homeomorph.refl DyadicSolenoid.Space :=
    (huniq invH hfix).trans (huniq (Homeomorph.refl _) rfl).symm
  let g : DyadicSolenoid.Space :=
    ⟨fun n ↦ Circle.exp (Real.pi / (2 : ℝ) ^ (n + 1)), fun n ↦ by
      change (Circle.exp (Real.pi / (2 : ℝ) ^ (n + 2))) ^ 2 =
        Circle.exp (Real.pi / (2 : ℝ) ^ (n + 1))
      rw [sq, ← Circle.exp_add]
      congr 1
      have h2 : (2 : ℝ) ^ (n + 2) = 2 * (2 : ℝ) ^ (n + 1) := by ring
      rw [h2]
      ring⟩
  have hinv_eq : invH g = g := congrArg (fun f : DyadicSolenoid.Space ≃ₜ DyadicSolenoid.Space ↦ f g)
    heq
  have h0 : ((g⁻¹ : DyadicSolenoid.Space).val 0 : ℂ) = (g.val 0 : ℂ) :=
    congrArg (fun x : DyadicSolenoid.Space ↦ (x.val 0 : ℂ)) hinv_eq
  have hg0 : (g.val 0 : ℂ) = Complex.I := by
    change Complex.exp (((Real.pi / (2 : ℝ) ^ (0 + 1) : ℝ) : ℂ) * Complex.I) = Complex.I
    norm_num [Complex.exp_pi_div_two_mul_I]
  have hginv0 : ((g⁻¹ : DyadicSolenoid.Space).val 0 : ℂ) = -Complex.I := by
    change ((g.val 0)⁻¹ : ℂ) = -Complex.I
    rw [hg0, Complex.inv_I]
  rw [hginv0, hg0] at h0
  have h2I : (2 : ℂ) * Complex.I = 0 := by linear_combination -h0
  have : Complex.I = 0 := (mul_eq_zero.1 h2I).resolve_left two_ne_zero
  exact Complex.I_ne_zero this

/-! ### 4. Piecewise-linear 2D bump homeomorphisms and SLH for `ℝ²` and `S²` -/

/-- Piecewise-linear 1D homeomorphism of `ℝ` supported on `[-a, a]` sending `0 ↦ c` (for `|c| < a`),
continuous jointly in `(c, x)`. -/
private def plBump1D (a : ℝ) (c x : ℝ) : ℝ :=
  if x ≤ -a then x
  else if x ≤ 0 then c + ((a + c) / a) * x
  else if x ≤ a then c + ((a - c) / a) * x
  else x

/-- Inverse of `plBump1D a c`: sends `c ↦ 0` and fixes `(-a, a)ᶜ`. -/
private def plBump1DInv (a : ℝ) (c y : ℝ) : ℝ :=
  if y ≤ -a then y
  else if y ≤ c then (a / (a + c)) * (y - c)
  else if y ≤ a then (a / (a - c)) * (y - c)
  else y

private theorem plBump1D_left_inv {a c : ℝ} (ha : 0 < a) (hc : |c| < a) (x : ℝ) :
    plBump1DInv a c (plBump1D a c x) = x := by
  have hc1 : -a < c := (abs_lt.1 hc).1
  have hc2 : c < a := (abs_lt.1 hc).2
  have hap : 0 < a + c := by linarith
  have ham : 0 < a - c := by linarith
  unfold plBump1D plBump1DInv
  by_cases h1 : x ≤ -a
  · simp [h1]
  · by_cases h2 : x ≤ 0
    · simp only [h1, h2, ↓reduceIte]
      have hle : c + ((a + c) / a) * x ≤ c := by
        have : ((a + c) / a) * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) h2
        linarith
      have hgt : -a < c + ((a + c) / a) * x := by
        have hmul : ((a + c) / a) * (-a) < ((a + c) / a) * x :=
          mul_lt_mul_of_pos_left (not_le.1 h1) (by positivity)
        have heq : ((a + c) / a) * (-a) = -(a + c) := by field_simp
        linarith
      simp only [not_le.2 hgt, hle, ↓reduceIte]
      field_simp
      ring
    · by_cases h3 : x ≤ a
      · simp only [h1, h2, h3, ↓reduceIte]
        have hgt1 : c < c + ((a - c) / a) * x := by
          have : 0 < ((a - c) / a) * x := mul_pos (by positivity) (not_le.1 h2)
          linarith
        have hgt0 : -a < c + ((a - c) / a) * x := by linarith
        have hle : c + ((a - c) / a) * x ≤ a := by
          have hmul : ((a - c) / a) * x ≤ ((a - c) / a) * a :=
            mul_le_mul_of_nonneg_left h3 (by positivity)
          have heq : ((a - c) / a) * a = a - c := by field_simp
          linarith
        simp only [not_le.2 hgt0, not_le.2 hgt1, hle, ↓reduceIte]
        field_simp
        ring
      · have hgt1 : a < x := not_le.1 h3
        simp only [h1, h2, h3, show ¬x ≤ c by linarith, ↓reduceIte]

private theorem plBump1D_right_inv {a c : ℝ} (ha : 0 < a) (hc : |c| < a) (y : ℝ) :
    plBump1D a c (plBump1DInv a c y) = y := by
  have hc1 : -a < c := (abs_lt.1 hc).1
  have hc2 : c < a := (abs_lt.1 hc).2
  have hap : 0 < a + c := by linarith
  have ham : 0 < a - c := by linarith
  unfold plBump1D plBump1DInv
  by_cases h1 : y ≤ -a
  · simp [h1]
  · by_cases h2 : y ≤ c
    · simp only [h1, h2, ↓reduceIte]
      have hle : (a / (a + c)) * (y - c) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)
      have hgt : -a < (a / (a + c)) * (y - c) := by
        have hmul : (a / (a + c)) * (-a - c) < (a / (a + c)) * (y - c) :=
          mul_lt_mul_of_pos_left (by linarith [not_le.1 h1]) (by positivity)
        have heq : (a / (a + c)) * (-a - c) = -a := by field_simp; ring
        linarith
      simp only [not_le.2 hgt, hle, ↓reduceIte]
      field_simp
      ring
    · by_cases h3 : y ≤ a
      · simp only [h1, h2, h3, ↓reduceIte]
        have hgt : 0 < (a / (a - c)) * (y - c) :=
          mul_pos (by positivity) (by linarith [not_le.1 h2])
        have hle : (a / (a - c)) * (y - c) ≤ a := by
          have hmul : (a / (a - c)) * (y - c) ≤ (a / (a - c)) * (a - c) :=
            mul_le_mul_of_nonneg_left (by linarith) (by positivity)
          have heq : (a / (a - c)) * (a - c) = a := by field_simp
          linarith
        simp only [show ¬(a / (a - c)) * (y - c) ≤ -a by linarith, not_le.2 hgt, hle, ↓reduceIte]
        field_simp
        ring
      · have hgt : a < y := not_le.1 h3
        simp only [h1, h2, h3, show ¬y ≤ 0 by linarith, ↓reduceIte]

private theorem continuous_plBump1D {a : ℝ} (ha : 0 < a) {Y : Type*} [TopologicalSpace Y]
    {g : Y → ℝ} (hg : Continuous g) :
    Continuous (fun p : Y × ℝ ↦ plBump1D a (g p.1) p.2) := by
  have h1 : Continuous (fun p : Y × ℝ ↦
      if p.2 ≤ 0 then g p.1 + ((a + g p.1) / a) * p.2
      else g p.1 + ((a - g p.1) / a) * p.2) := by
    refine Continuous.if_le ?_ ?_ continuous_snd continuous_const fun p hp ↦ ?_
    · fun_prop
    · fun_prop
    · simp [hp]
  have h2 : Continuous (fun p : Y × ℝ ↦
      if p.2 ≤ a then (if p.2 ≤ 0 then g p.1 + ((a + g p.1) / a) * p.2
        else g p.1 + ((a - g p.1) / a) * p.2) else p.2) := by
    refine Continuous.if_le h1 continuous_snd continuous_snd continuous_const fun p hp ↦ ?_
    rw [hp]
    simp only [not_le.2 ha, ↓reduceIte]
    field_simp
    ring
  have h3 : Continuous (fun p : Y × ℝ ↦
      if p.2 ≤ -a then p.2
      else if p.2 ≤ a then (if p.2 ≤ 0 then g p.1 + ((a + g p.1) / a) * p.2
        else g p.1 + ((a - g p.1) / a) * p.2) else p.2) := by
    refine Continuous.if_le continuous_snd h2 continuous_snd continuous_const fun p hp ↦ ?_
    rw [hp]
    simp only [show -a ≤ a by linarith, show -a ≤ 0 by linarith, ↓reduceIte]
    field_simp
    ring
  refine h3.congr fun ⟨y, x⟩ ↦ ?_
  unfold plBump1D
  by_cases hA : x ≤ -a
  · simp [hA]
  · by_cases hB : x ≤ 0
    · simp [hA, hB, show x ≤ a by linarith]
    · by_cases hC : x ≤ a <;> simp [hA, hB, hC]

private theorem continuous_plBump1DInv {a : ℝ} (ha : 0 < a) {Y : Type*} [TopologicalSpace Y]
    {g : Y → ℝ} (hg : Continuous g) (hgb : ∀ y, |g y| < a) :
    Continuous (fun p : Y × ℝ ↦ plBump1DInv a (g p.1) p.2) := by
  have hpos1 : ∀ y, a + g y ≠ 0 := fun y ↦ by linarith [(abs_lt.1 (hgb y)).1]
  have hpos2 : ∀ y, a - g y ≠ 0 := fun y ↦ by linarith [(abs_lt.1 (hgb y)).2]
  have h1 : Continuous (fun p : Y × ℝ ↦
      if p.2 ≤ g p.1 then (a / (a + g p.1)) * (p.2 - g p.1)
      else (a / (a - g p.1)) * (p.2 - g p.1)) := by
    refine Continuous.if_le ?_ ?_ continuous_snd (hg.comp continuous_fst) fun p hp ↦ ?_
    · exact (continuous_const.div (continuous_const.add (hg.comp continuous_fst))
        fun p ↦ hpos1 p.1).mul (continuous_snd.sub (hg.comp continuous_fst))
    · exact (continuous_const.div (continuous_const.sub (hg.comp continuous_fst))
        fun p ↦ hpos2 p.1).mul (continuous_snd.sub (hg.comp continuous_fst))
    · simp [hp]
  have h2 : Continuous (fun p : Y × ℝ ↦
      if p.2 ≤ a then (if p.2 ≤ g p.1 then (a / (a + g p.1)) * (p.2 - g p.1)
        else (a / (a - g p.1)) * (p.2 - g p.1)) else p.2) := by
    refine Continuous.if_le h1 continuous_snd continuous_snd continuous_const fun p hp ↦ ?_
    have hlt : g p.1 < a := (abs_lt.1 (hgb p.1)).2
    rw [hp]
    simp only [not_le.2 hlt, ↓reduceIte]
    have hne := hpos2 p.1
    field_simp
  have h3 : Continuous (fun p : Y × ℝ ↦
      if p.2 ≤ -a then p.2
      else if p.2 ≤ a then (if p.2 ≤ g p.1 then (a / (a + g p.1)) * (p.2 - g p.1)
        else (a / (a - g p.1)) * (p.2 - g p.1)) else p.2) := by
    refine Continuous.if_le continuous_snd h2 continuous_snd continuous_const fun p hp ↦ ?_
    have hgt : -a < g p.1 := (abs_lt.1 (hgb p.1)).1
    rw [hp]
    simp only [show -a ≤ a by linarith, show -a ≤ g p.1 by linarith, ↓reduceIte]
    have hne := hpos1 p.1
    field_simp
    ring
  refine h3.congr fun ⟨y, x⟩ ↦ ?_
  unfold plBump1DInv
  have hlt := (abs_lt.1 (hgb y)).2
  by_cases hA : x ≤ -a
  · simp [hA]
  · by_cases hB : x ≤ g y
    · simp [hA, hB, show x ≤ a by linarith]
    · by_cases hC : x ≤ a <;> simp [hA, hB, hC]

/-- Construct a homeomorphism of `ℝ × ℝ` supported inside `(-a, a) × (-a, a)` moving `(0, 0)` to
any `(u, v) ∈ (-a, a) × (-a, a)`. -/
private def planeOriginBump {a u v : ℝ} (ha : 0 < a) (hu : |u| < a) (hv : |v| < a) :
    (ℝ × ℝ) ≃ₜ (ℝ × ℝ) :=
  let φ₁ : ℝ → ℝ := fun y ↦ max 0 (1 - |y| / a) * u
  have hφ₁_cont : Continuous φ₁ := by fun_prop
  have hφ₁_bd : ∀ y, |φ₁ y| < a := fun y ↦ by
    have h0 : 0 ≤ max 0 (1 - |y| / a) := le_max_left _ _
    have h1 : max 0 (1 - |y| / a) ≤ 1 := max_le (by norm_num) (by
      have : 0 ≤ |y| / a := div_nonneg (abs_nonneg y) ha.le
      linarith)
    rw [abs_mul, abs_of_nonneg h0]
    calc max 0 (1 - |y| / a) * |u| ≤ 1 * |u| := mul_le_mul_of_nonneg_right h1 (abs_nonneg u)
      _ < a := by linarith
  let F₁ : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) :=
    { toEquiv :=
        { toFun := fun p ↦ (plBump1D a (φ₁ p.2) p.1, p.2)
          invFun := fun p ↦ (plBump1DInv a (φ₁ p.2) p.1, p.2)
          left_inv := fun ⟨x, y⟩ ↦ Prod.ext (plBump1D_left_inv ha (hφ₁_bd y) x) rfl
          right_inv := fun ⟨x, y⟩ ↦ Prod.ext (plBump1D_right_inv ha (hφ₁_bd y) x) rfl }
      continuous_toFun :=
        ((continuous_plBump1D ha hφ₁_cont).comp (continuous_snd.prodMk continuous_fst)).prodMk
          continuous_snd
      continuous_invFun :=
        ((continuous_plBump1DInv ha hφ₁_cont hφ₁_bd).comp
          (continuous_snd.prodMk continuous_fst)).prodMk continuous_snd }
  let δ : ℝ := a - |u|
  have hδ : 0 < δ := by dsimp only [δ]; linarith
  let φ₂ : ℝ → ℝ := fun x ↦ max 0 (1 - |x - u| / δ) * v
  have hφ₂_cont : Continuous φ₂ := by fun_prop
  have hφ₂_bd : ∀ x, |φ₂ x| < a := fun x ↦ by
    have h0 : 0 ≤ max 0 (1 - |x - u| / δ) := le_max_left _ _
    have h1 : max 0 (1 - |x - u| / δ) ≤ 1 := max_le (by norm_num) (by
      have : 0 ≤ |x - u| / δ := div_nonneg (abs_nonneg _) hδ.le
      linarith)
    rw [abs_mul, abs_of_nonneg h0]
    calc max 0 (1 - |x - u| / δ) * |v| ≤ 1 * |v| := mul_le_mul_of_nonneg_right h1 (abs_nonneg v)
      _ < a := by linarith
  let F₂ : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) :=
    { toEquiv :=
        { toFun := fun p ↦ (p.1, plBump1D a (φ₂ p.1) p.2)
          invFun := fun p ↦ (p.1, plBump1DInv a (φ₂ p.1) p.2)
          left_inv := fun ⟨x, y⟩ ↦ Prod.ext rfl (plBump1D_left_inv ha (hφ₂_bd x) y)
          right_inv := fun ⟨x, y⟩ ↦ Prod.ext rfl (plBump1D_right_inv ha (hφ₂_bd x) y) }
      continuous_toFun := continuous_fst.prodMk (continuous_plBump1D ha hφ₂_cont)
      continuous_invFun := continuous_fst.prodMk (continuous_plBump1DInv ha hφ₂_cont hφ₂_bd) }
  F₁.trans F₂

private theorem planeOriginBump_apply {a u v : ℝ} (ha : 0 < a) (hu : |u| < a) (hv : |v| < a)
    (p : ℝ × ℝ) :
    planeOriginBump ha hu hv p =
      (plBump1D a (max 0 (1 - |p.2| / a) * u) p.1,
       plBump1D a (max 0 (1 - |plBump1D a (max 0 (1 - |p.2| / a) * u) p.1 - u| / (a - |u|)) * v)
         p.2) :=
  rfl

private theorem planeOriginBump_zero {a u v : ℝ} (ha : 0 < a) (hu : |u| < a) (hv : |v| < a) :
    planeOriginBump ha hu hv (0, 0) = (u, v) := by
  have hpl0 : ∀ c : ℝ, plBump1D a c 0 = c := fun c ↦ by
    unfold plBump1D
    simp only [show ¬(0 : ℝ) ≤ -a by linarith, le_rfl, ↓reduceIte]
    ring
  rw [planeOriginBump_apply]
  have h1 : max (0 : ℝ) (1 - |(0 : ℝ)| / a) * u = u := by simp
  have h2 : max (0 : ℝ) (1 - |u - u| / (a - |u|)) * v = v := by simp
  rw [h1, hpl0, h2, hpl0]

private theorem planeOriginBump_eq_self {a u v : ℝ} (ha : 0 < a) (hu : |u| < a) (hv : |v| < a)
    {p : ℝ × ℝ} (hp : ¬(|p.1| < a ∧ |p.2| < a)) :
    planeOriginBump ha hu hv p = p := by
  have hpl_id_c0 : ∀ z : ℝ, plBump1D a 0 z = z := fun z ↦ by
    unfold plBump1D
    by_cases h1 : z ≤ -a
    · simp [h1]
    · by_cases h2 : z ≤ 0
      · simp only [h1, h2, ↓reduceIte, add_zero, zero_add, div_self (ne_of_gt ha), one_mul]
      · by_cases h3 : z ≤ a
        · simp only [h1, h2, h3, ↓reduceIte, sub_zero, zero_add, div_self (ne_of_gt ha), one_mul]
        · simp [h1, h2, h3]
  have hpl_out : ∀ c z : ℝ, ¬(|z| < a) → plBump1D a c z = z := fun c z hz ↦ by
    unfold plBump1D
    rcases le_or_gt z (-a) with hle | hgt
    · simp [hle]
    · have hgt' : a ≤ z := by
        rcases le_or_gt a z with h | h
        · exact h
        · exfalso; exact hz (abs_lt.2 ⟨hgt, h⟩)
      rcases lt_or_eq_of_le hgt' with hlt | rfl
      · simp only [not_le.2 hgt, show ¬z ≤ 0 by linarith, not_le.2 hlt, ↓reduceIte]
      · simp only [not_le.2 hgt, show ¬a ≤ 0 by linarith, le_rfl, ↓reduceIte]
        field_simp
        ring
  rw [planeOriginBump_apply]
  by_cases hp2 : |p.2| < a
  · have hp1 : ¬(|p.1| < a) := fun h1 ↦ hp ⟨h1, hp2⟩
    have hF1 : plBump1D a (max 0 (1 - |p.2| / a) * u) p.1 = p.1 := hpl_out _ p.1 hp1
    rw [hF1]
    have hdist : a - |u| ≤ |p.1 - u| := by
      have htri : |p.1| ≤ |p.1 - u| + |u| := by
        have := abs_add_le (p.1 - u) u
        simpa using this
      linarith [not_lt.1 hp1]
    have hφ2 : max (0 : ℝ) (1 - |p.1 - u| / (a - |u|)) * v = 0 := by
      have hdiv : 1 ≤ |p.1 - u| / (a - |u|) := (one_le_div (by linarith)).2 hdist
      rw [max_eq_left (by linarith), zero_mul]
    rw [hφ2, hpl_id_c0]
  · have hφ1 : max (0 : ℝ) (1 - |p.2| / a) * u = 0 := by
      have hdiv : 1 ≤ |p.2| / a := (one_le_div ha).2 (not_lt.1 hp2)
      rw [max_eq_left (by linarith), zero_mul]
    rw [hφ1, hpl_id_c0, hpl_out _ p.2 hp2]

/-- The Euclidean plane `ℝ × ℝ` is strongly locally homogeneous. -/
theorem plane_slh : StronglyLocallyHomogeneousSpace (ℝ × ℝ) := by
  refine ⟨fun ⟨x₀, y₀⟩ W hWo hxyW ↦ ?_⟩
  rw [Metric.isOpen_iff] at hWo
  obtain ⟨ε, hε, hball⟩ := hWo (x₀, y₀) hxyW
  let a : ℝ := ε / 2
  have ha : 0 < a := half_pos hε
  let U : Set (ℝ × ℝ) := {p | |p.1 - x₀| < a ∧ |p.2 - y₀| < a}
  have hUo : IsOpen U :=
    (isOpen_lt (continuous_abs.comp (continuous_fst.sub continuous_const)) continuous_const).inter
      (isOpen_lt (continuous_abs.comp (continuous_snd.sub continuous_const)) continuous_const)
  have hUW : U ⊆ W := fun ⟨x, y⟩ ⟨hx, hy⟩ ↦ by
    apply hball
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    dsimp only [a] at hx hy ⊢
    exact ⟨by rw [Real.dist_eq]; linarith, by rw [Real.dist_eq]; linarith⟩
  have h0_to : ∀ p ∈ U, ∃ h : (ℝ × ℝ) ≃ₜ (ℝ × ℝ), h (x₀, y₀) = p ∧ ∀ w ∉ U, h w = w := by
    rintro ⟨x₁, y₁⟩ ⟨hx₁, hy₁⟩
    dsimp only at hx₁ hy₁
    let tr : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) :=
      (Homeomorph.addRight (-x₀)).prodCongr (Homeomorph.addRight (-y₀))
    let h : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) :=
      tr.trans ((planeOriginBump ha hx₁ hy₁).trans tr.symm)
    refine ⟨h, ?_, fun ⟨x, y⟩ hxy ↦ ?_⟩
    · have htr0 : tr (x₀, y₀) = (0, 0) := by
        change (x₀ + -x₀, y₀ + -y₀) = (0, 0); simp
      simp only [h, Homeomorph.trans_apply, htr0, planeOriginBump_zero]
      exact Prod.ext
        ((Homeomorph.addRight (-x₀)).symm_apply_eq.2 (by simp [sub_eq_add_neg]))
        ((Homeomorph.addRight (-y₀)).symm_apply_eq.2 (by simp [sub_eq_add_neg]))
    · have htr_out : ¬(|(tr (x, y)).1| < a ∧ |(tr (x, y)).2| < a) := by
        intro hmem
        apply hxy
        exact ⟨by simpa [tr, sub_eq_add_neg] using hmem.1,
               by simpa [tr, sub_eq_add_neg] using hmem.2⟩
      simp only [h, Homeomorph.trans_apply, planeOriginBump_eq_self ha hx₁ hy₁ htr_out,
        Homeomorph.symm_apply_apply]
  refine ⟨U, hUo, ⟨by simp [ha], by simp [ha]⟩, hUW, fun a₁ ha₁ b₁ hb₁ ↦ ?_⟩
  obtain ⟨h₁, hh₁, hsupp₁⟩ := h0_to a₁ ha₁
  obtain ⟨h₂, hh₂, hsupp₂⟩ := h0_to b₁ hb₁
  refine ⟨h₁.symm.trans h₂, ?_, fun w hw ↦ ?_⟩
  · have : h₁.symm a₁ = (x₀, y₀) := h₁.symm_apply_eq.2 hh₁.symm
    simp [this, hh₂]
  · have hw1 : h₁.symm w = w := h₁.symm_apply_eq.2 (hsupp₁ w hw).symm
    simp [hw1, hsupp₂ w hw]

/-- The Euclidean plane `ℝ × ℝ` has a non-torsion homeomorphism group (translation by `(1, 0)`). -/
theorem plane_not_torsion : ¬TorsionHomeomorphismGroup (ℝ × ℝ) := by
  intro htor
  let h : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) := (Homeomorph.addRight (1 : ℝ)).prodCongr (Homeomorph.refl ℝ)
  obtain ⟨k, hk, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hpow : ∀ m : ℕ, ((h : (ℝ × ℝ) → (ℝ × ℝ))^[m] (0, 0)).1 = (m : ℝ) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      change ((h : _)^[m] (0, 0)).1 + 1 = (m + 1 : ℕ)
      rw [ih]; push_cast; rfl
  have h0 := congrArg Prod.fst (congrFun hiter (0, 0))
  rw [hpow k] at h0
  exact (Nat.cast_ne_zero.2 (Nat.ne_of_gt hk)) h0

/-- The Euclidean plane `ℝ × ℝ` fails the homeomorphism fixed-point property. -/
theorem plane_not_hfpp : ¬HomeomorphismFixedPointProperty (ℝ × ℝ) := by
  intro hfpp
  let h : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) := (Homeomorph.addRight (1 : ℝ)).prodCongr (Homeomorph.refl ℝ)
  obtain ⟨⟨x, y⟩, hxy⟩ := HomeomorphismFixedPointProperty.out h
  have h1 : x + 1 = x := congrArg Prod.fst hxy
  linarith

/-- The 2-sphere `S²` is strongly locally homogeneous (via stereographic projection and
`plane_slh`). -/
theorem sphere_slh :
    StronglyLocallyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have _ : StronglyLocallyHomogeneousSpace (ℝ × ℝ) := plane_slh
  obtain ⟨eS⟩ := TopologyByExample.Sphere.nonempty_onePoint_plane_homeomorph
  have hslh_at_some : ∀ (z : ℝ × ℝ) (W : Set (OnePoint (ℝ × ℝ))),
      IsOpen W → OnePoint.some z ∈ W →
      ∃ U, IsOpen U ∧ OnePoint.some z ∈ U ∧ U ⊆ W ∧
        ∀ a ∈ U, ∀ b ∈ U,
          ∃ h : OnePoint (ℝ × ℝ) ≃ₜ OnePoint (ℝ × ℝ),
            h a = b ∧ ∀ w ∉ U, h w = w := by
    intro z W hWo hzW
    let W₀ : Set (ℝ × ℝ) := OnePoint.some ⁻¹' W
    have hW₀o : IsOpen W₀ := hWo.preimage OnePoint.continuous_coe
    obtain ⟨U₀, hU₀o, hzU₀, hU₀W₀, hact⟩ := StronglyLocallyHomogeneousSpace.out z W₀ hW₀o hzW
    refine ⟨OnePoint.some '' U₀, OnePoint.isOpenEmbedding_coe.isOpenMap U₀ hU₀o,
      ⟨z, hzU₀, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨a, haU₀, rfl⟩; exact hU₀W₀ haU₀
    · rintro _ ⟨a, haU₀, rfl⟩ _ ⟨b, hbU₀, rfl⟩
      obtain ⟨f, hfa, hsupp⟩ := hact a haU₀ b hbU₀
      refine ⟨onePointHomeoLift f, congrArg OnePoint.some hfa, fun w hw ↦ ?_⟩
      cases w with
      | infty => rfl
      | coe c =>
        have hcU₀ : c ∉ U₀ := fun hc ↦ hw ⟨c, hc, rfl⟩
        exact congrArg OnePoint.some (hsupp c hcU₀)
  have hx₀_slh : ∀ (W : Set (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)),
      IsOpen W → eS (OnePoint.some (0, 0)) ∈ W →
      ∃ U, IsOpen U ∧ eS (OnePoint.some (0, 0)) ∈ U ∧ U ⊆ W ∧
        ∀ a ∈ U, ∀ b ∈ U,
          ∃ h : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ≃ₜ
              Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1,
            h a = b ∧ ∀ w ∉ U, h w = w := by
    intro W hWo hx₀W
    obtain ⟨U, hUo, h0U, hUW, hact⟩ :=
      hslh_at_some (0, 0) (eS ⁻¹' W) (hWo.preimage eS.continuous) hx₀W
    refine ⟨eS '' U, eS.isOpenMap U hUo, ⟨OnePoint.some (0, 0), h0U, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨a, haU, rfl⟩; exact hUW haU
    · rintro _ ⟨a, haU, rfl⟩ _ ⟨b, hbU, rfl⟩
      obtain ⟨h, hha, hsupp⟩ := hact a haU b hbU
      refine ⟨eS.symm.trans (h.trans eS), by simp [hha], fun w hw ↦ ?_⟩
      have hws : eS.symm w ∉ U := fun hmem ↦ hw ⟨eS.symm w, hmem, eS.apply_symm_apply w⟩
      simp [hsupp (eS.symm w) hws]
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  obtain ⟨g, hgx⟩ := TopologyByExample.PolishSpaces.sphere_homogeneous.out
    (eS (OnePoint.some (0, 0))) x
  obtain ⟨U, hUo, h0U, hUW, hact⟩ :=
    hx₀_slh (g ⁻¹' W) (hWo.preimage g.continuous) (by simpa [hgx] using hxW)
  refine ⟨g '' U, g.isOpenMap U hUo, ⟨eS (OnePoint.some (0, 0)), h0U, hgx⟩, ?_, ?_⟩
  · rintro _ ⟨a, haU, rfl⟩; exact hUW haU
  · rintro _ ⟨a, haU, rfl⟩ _ ⟨b, hbU, rfl⟩
    obtain ⟨h, hha, hsupp⟩ := hact a haU b hbU
    refine ⟨g.symm.trans (h.trans g), by simp [hha], fun w hw ↦ ?_⟩
    have hwg : g.symm w ∉ U := fun hmem ↦ hw ⟨g.symm w, hmem, g.apply_symm_apply w⟩
    simp [hsupp (g.symm w) hwg]

/-! ### 5. Concrete wrappers for rigid-dendrite disjoint sums -/

/-- `RigidDendrite ⊕ RigidDendrite` has finite homeomorphism group (`≅ ℤ/2ℤ`). -/
theorem twoRigidDendrites_finiteHomeo :
    FiniteHomeomorphismGroup (RigidDendrite ⊕ RigidDendrite) := by
  have _ : RigidSpace RigidDendrite := RigidDendrite.rigidSpace
  have _ : PreconnectedSpace RigidDendrite := RigidDendrite.connectedSpace.toPreconnectedSpace
  have _ : Nonempty RigidDendrite := RigidDendrite.connectedSpace.toNonempty
  exact selfSum_finiteHomeo

/-- `RigidDendrite ⊕ RigidDendrite` has abelian homeomorphism group (`≅ ℤ/2ℤ`). -/
theorem twoRigidDendrites_abelian :
    AbelianHomeomorphismGroup (RigidDendrite ⊕ RigidDendrite) := by
  have _ : RigidSpace RigidDendrite := RigidDendrite.rigidSpace
  have _ : PreconnectedSpace RigidDendrite := RigidDendrite.connectedSpace.toPreconnectedSpace
  have _ : Nonempty RigidDendrite := RigidDendrite.connectedSpace.toNonempty
  exact selfSum_abelian

/-- `RigidDendrite ⊕ RigidDendrite` is not rigid. -/
theorem twoRigidDendrites_not_rigid :
    ¬RigidSpace (RigidDendrite ⊕ RigidDendrite) := by
  have _ : Nonempty RigidDendrite := RigidDendrite.connectedSpace.toNonempty
  exact selfSum_not_rigid

/-- `RigidDendrite ⊕ RigidDendrite` fails the homeomorphism fixed-point property. -/
theorem twoRigidDendrites_not_hfpp :
    ¬HomeomorphismFixedPointProperty (RigidDendrite ⊕ RigidDendrite) :=
  selfSum_not_hfpp

/-- `RigidDendrite ⊕ (RigidDendrite ⊕ RigidDendrite)` has finite homeomorphism group (`≅ S₃`). -/
theorem threeRigidDendrites_finiteHomeo :
    FiniteHomeomorphismGroup (RigidDendrite ⊕ (RigidDendrite ⊕ RigidDendrite)) := by
  have _ : RigidSpace RigidDendrite := RigidDendrite.rigidSpace
  have _ : PreconnectedSpace RigidDendrite := RigidDendrite.connectedSpace.toPreconnectedSpace
  have _ : Nonempty RigidDendrite := RigidDendrite.connectedSpace.toNonempty
  exact tripleSum_finiteHomeo

/-- `RigidDendrite ⊕ (RigidDendrite ⊕ RigidDendrite)` has non-abelian homeomorphism group. -/
theorem threeRigidDendrites_not_abelian :
    ¬AbelianHomeomorphismGroup (RigidDendrite ⊕ (RigidDendrite ⊕ RigidDendrite)) := by
  have _ : Nonempty RigidDendrite := RigidDendrite.connectedSpace.toNonempty
  exact tripleSum_not_abelian

/-- `RigidDendrite ⊕ (RigidDendrite ⊕ RigidDendrite)` fails HFPP. -/
theorem threeRigidDendrites_not_hfpp :
    ¬HomeomorphismFixedPointProperty (RigidDendrite ⊕ (RigidDendrite ⊕ RigidDendrite)) :=
  tripleSum_not_hfpp

/-- `OpenRigidDendrite ⊕ OpenRigidDendrite` has finite homeomorphism group (`≅ ℤ/2ℤ`). -/
theorem twoOpenRigidDendrites_finiteHomeo :
    FiniteHomeomorphismGroup (OpenRigidDendrite ⊕ OpenRigidDendrite) := by
  have _ : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace
  have _ : PreconnectedSpace OpenRigidDendrite :=
    OpenRigidDendrite.connectedSpace.toPreconnectedSpace
  have _ : Nonempty OpenRigidDendrite := OpenRigidDendrite.connectedSpace.toNonempty
  exact selfSum_finiteHomeo

/-- `OpenRigidDendrite ⊕ OpenRigidDendrite` has abelian homeomorphism group (`≅ ℤ/2ℤ`). -/
theorem twoOpenRigidDendrites_abelian :
    AbelianHomeomorphismGroup (OpenRigidDendrite ⊕ OpenRigidDendrite) := by
  have _ : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace
  have _ : PreconnectedSpace OpenRigidDendrite :=
    OpenRigidDendrite.connectedSpace.toPreconnectedSpace
  have _ : Nonempty OpenRigidDendrite := OpenRigidDendrite.connectedSpace.toNonempty
  exact selfSum_abelian

/-- `OpenRigidDendrite ⊕ OpenRigidDendrite` is not rigid. -/
theorem twoOpenRigidDendrites_not_rigid :
    ¬RigidSpace (OpenRigidDendrite ⊕ OpenRigidDendrite) := by
  have _ : Nonempty OpenRigidDendrite := OpenRigidDendrite.connectedSpace.toNonempty
  exact selfSum_not_rigid

/-- `OpenRigidDendrite ⊕ OpenRigidDendrite` fails HFPP. -/
theorem twoOpenRigidDendrites_not_hfpp :
    ¬HomeomorphismFixedPointProperty (OpenRigidDendrite ⊕ OpenRigidDendrite) :=
  selfSum_not_hfpp

/-- `OpenRigidDendrite ⊕ (OpenRigidDendrite ⊕ OpenRigidDendrite)` has finite homeomorphism group. -/
theorem threeOpenRigidDendrites_finiteHomeo :
    FiniteHomeomorphismGroup (OpenRigidDendrite ⊕ (OpenRigidDendrite ⊕ OpenRigidDendrite)) := by
  have _ : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace
  have _ : PreconnectedSpace OpenRigidDendrite :=
    OpenRigidDendrite.connectedSpace.toPreconnectedSpace
  have _ : Nonempty OpenRigidDendrite := OpenRigidDendrite.connectedSpace.toNonempty
  exact tripleSum_finiteHomeo

/-- `OpenRigidDendrite ⊕ (OpenRigidDendrite ⊕ OpenRigidDendrite)` has non-abelian `Homeo`. -/
theorem threeOpenRigidDendrites_not_abelian :
    ¬AbelianHomeomorphismGroup (OpenRigidDendrite ⊕ (OpenRigidDendrite ⊕ OpenRigidDendrite)) := by
  have _ : Nonempty OpenRigidDendrite := OpenRigidDendrite.connectedSpace.toNonempty
  exact tripleSum_not_abelian

/-- `OpenRigidDendrite ⊕ (OpenRigidDendrite ⊕ OpenRigidDendrite)` fails HFPP. -/
theorem threeOpenRigidDendrites_not_hfpp :
    ¬HomeomorphismFixedPointProperty
      (OpenRigidDendrite ⊕ (OpenRigidDendrite ⊕ OpenRigidDendrite)) :=
  tripleSum_not_hfpp

end TopologyByExample.HomeoGroups

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.HomogeneousMore
section _Consolidated_010

/-!
# Homogeneous extensions, planes and products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem transitive_of_to_point (p : X)
    (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = p) : HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e, he⟩ := h x
  obtain ⟨d, hd⟩ := h y
  exact ⟨e.trans d.symm, d.eq_symm_apply.mpr (hd.trans he.symm) |>.symm⟩

private theorem homogeneous_add {G : Type*} [AddCommGroup G]
    (p : X ≃ G) (hc : ∀ a : G, Continuous fun x ↦ p.symm (p x + a)) :
    HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  let e : X ≃ X := p.trans ((Equiv.addRight (p y - p x)).trans p.symm)
  refine ⟨⟨e, hc _, ?_⟩, ?_⟩
  · change Continuous fun z ↦ e.symm z
    simp only [e, Equiv.symm_trans_apply, Equiv.addRight_symm]
    exact hc _
  change p.symm (p x + (p y - p x)) = y
  rw [add_comm, sub_add_cancel, p.symm_apply_apply]

/-- Every translation preserves compact complements. -/
theorem CompactComplement.homogeneous : HomogeneousSpace CompactComplement := by
  apply homogeneous_add toReal
  intro a
  constructor
  intro U hu
  rcases isOpen_iff.mp hu with he | hc
  · simp [he]
  refine isOpen_iff.mpr (.inr ?_)
  convert hc.image (continuous_id.sub (continuous_const (y := a))) using 1
  ext r
  change r + a ∉ (ofReal ⁻¹' U) ↔ ∃ s : ℝ, s ∉ (ofReal ⁻¹' U) ∧ s - a = r
  exact ⟨fun hr ↦ ⟨r + a, hr, by ring⟩,
    fun ⟨s, hs, he⟩ ↦ (show r + a = s by linarith) ▸ hs⟩

/-- Translations preserve discs with the prescribed horizontal deletions. -/
theorem DeletedDiscPlane.homogeneous {S : Set ℝ} : HomogeneousSpace (DeletedDiscPlane S) := by
  apply homogeneous_add (show DeletedDiscPlane S ≃ ℝ × ℝ from Equiv.refl _)
  intro a
  constructor
  intro U hu
  refine isOpen_iff.mpr fun p hp ↦ ?_
  obtain ⟨r, hr, hs⟩ := isOpen_iff.mp hu (ofPlane (toPlane p + a)) hp
  refine ⟨r, hr, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  apply hs
  exact ⟨z + a, by simpa [nbhd, disc, deleted, add_sub_add_right_eq_sub] using hz, rfl⟩

/-- Translation sends lines to lines. -/
theorem RadialPlane.homogeneous : HomogeneousSpace RadialPlane := by
  apply homogeneous_add (show RadialPlane ≃ ℝ × ℝ from Equiv.refl _)
  intro a
  constructor
  intro U hu
  refine isOpen_iff.mpr fun p v ↦ ?_
  convert isOpen_iff.mp hu (p + a) v using 1
  ext t
  change ofPlane (p + t • v + a) ∈ U ↔ ofPlane (p + a + t • v) ∈ U
  rw [add_right_comm]

open Cardinal in
/-- Group the coordinates into countable blocks and use Hilbert cube homogeneity. -/
theorem ContinuumCube.homogeneous : HomogeneousSpace ContinuumCube := by
  have he : #(unitInterval × ℕ) = #unitInterval := by
    rw [mk_prod, mk_unitInterval, mk_nat, lift_id, lift_id, continuum_mul_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let d : (unitInterval → ℕ → unitInterval) ≃ₜ ContinuumCube :=
    Homeomorph.piCurry.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ : unitInterval ↦ unitInterval) e)
  apply (Homeomorph.homogeneousSpace_iff d).mp
  refine ⟨fun x y ↦ ?_⟩
  choose g hg using fun i ↦ PolishSpaces.hilbertCube_homogeneous.out (x i) (y i)
  exact ⟨Homeomorph.piCongrRight g, funext hg⟩

/-- Every transposition preserves a free ultrafilter. -/
theorem UltrafilterTopology.homogeneous {F : Ultrafilter ℕ} (hF : (F : Filter ℕ) ≤ cofinite) :
    HomogeneousSpace (UltrafilterTopology F) := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  have hc : Continuous (Equiv.swap x y) := by
    constructor
    intro U hu
    rcases isOpen_iff.mp hu with hu | he
    · have hh : ({x, y} : Set (UltrafilterTopology F))ᶜ ∈ filter F :=
        Ultrafilter.compl_mem_iff_notMem.mpr (notMem_filter_of_finite hF (by simp))
      refine isOpen_iff.mpr (.inl (mem_of_superset (inter_mem hu hh) ?_))
      rintro z ⟨hz, hne⟩
      simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hne
      simpa [Equiv.swap_apply_of_ne_of_ne hne.1 hne.2] using hz
    simp [he]
  exact ⟨⟨Equiv.swap x y, hc, hc⟩, Equiv.swap_apply_left _ _⟩

/-- The chosen free ultrafilter gives a homogeneous topology. -/
theorem UltrafilterTopology.homogeneous_hyperfilter :
    HomogeneousSpace (UltrafilterTopology (hyperfilter ℕ)) :=
  homogeneous hyperfilter_le_cofinite

namespace PointedExtension

private theorem transfer {D : Set ℝ} {x : ℝ} {e : ℝ ≃ₜ ℝ}
    (he : ∀ t ≠ x, t ∈ D → e t ∈ D) :
    Continuous (fun z : PointedExtension D ↦
      (toReal.symm (e (toReal z)) : PointedExtension D)) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ tendsto_def.mpr fun V hv ↦ ?_
  obtain ⟨hz, U, hu, hs⟩ := mem_nhds_iff'.mp hv
  apply mem_nhds_iff'.mpr
  let W := e ⁻¹' U ∩ ({x} \ {toReal z})ᶜ
  have hw : W ∈ 𝓝 (toReal z) := by
    have hc : ({x} \ {toReal z} : Set ℝ).Finite := (finite_singleton _).subset sdiff_subset
    exact inter_mem (e.continuous.continuousAt hu) (hc.isClosed.isOpen_compl.mem_nhds (by simp))
  refine ⟨hz, W, hw, fun t ht ↦ ?_⟩
  change toReal t ∈ D ∩ W at ht
  by_cases h : t = z
  · subst t; exact hz
  exact hs (show e (toReal t) ∈ D ∩ U from
    ⟨he _ (fun h' ↦ ht.2.2 ⟨h', fun h'' ↦ h (toReal.injective h'')⟩) ht.1, ht.2.1⟩)

private theorem move_to_zero (x : ℝ) :
    ∃ e : ℝ ≃ₜ ℝ, e x = 0 ∧ ∀ t ≠ x,
      t ∈ range ((↑) : ℚ → ℝ) ↔ e t ∈ range ((↑) : ℚ → ℝ) := by
  let Q := range ((↑) : ℚ → ℝ)
  have hc : Q.Countable := countable_range _
  have hd : Dense Q := Rat.denseRange_cast
  obtain ⟨e, he⟩ := PolishSpaces.realLine_countableDenseHomogeneous.out (insert x Q) Q
    (hc.insert x) (hd.mono (subset_insert _ _)) hc hd
  obtain ⟨r, hr⟩ : e x ∈ Q := he ▸ mem_image_of_mem e (mem_insert x Q)
  refine ⟨e.trans (Homeomorph.addRight (-e x)), add_neg_cancel _, fun t ht ↦ ?_⟩
  have hh : e t ∈ Q ↔ t ∈ Q := by
    conv_lhs => rw [← he]
    rw [e.injective.mem_set_image, mem_insert_iff, or_iff_right ht]
  change t ∈ Q ↔ e t + -e x ∈ Q
  rw [← hh, ← hr]
  constructor
  · rintro ⟨a, ha⟩
    exact ⟨a - r, by push_cast; rw [ha]; ring⟩
  rintro ⟨a, ha⟩
  exact ⟨a + r, by push_cast; linarith⟩

private theorem homogeneous_of_cut (D : Set ℝ)
    (hD : ∀ t s : ℝ, (t ∈ range ((↑) : ℚ → ℝ) ↔ s ∈ range ((↑) : ℚ → ℝ)) →
      (t ∈ D ↔ s ∈ D)) : HomogeneousSpace (PointedExtension D) := by
  apply transitive_of_to_point (toReal.symm 0)
  intro x
  obtain ⟨e, hx, he⟩ := move_to_zero (toReal x)
  let d : PointedExtension D ≃ PointedExtension D :=
    (toReal (D := D)).trans (e.toEquiv.trans toReal.symm)
  have h : Continuous d := transfer (e := e) (x := toReal x)
    fun t ht ↦ (hD _ _ (he t ht)).mp
  have h' : Continuous d.symm := by
    apply transfer (e := e.symm) (x := e (toReal x))
    intro t ht
    have he' := hD _ _ (he (e.symm t) (fun h ↦ ht (e.symm_apply_eq.mp h)))
    rw [e.apply_symm_apply] at he'
    exact he'.mpr
  exact ⟨⟨d, h, h'⟩, congrArg toReal.symm hx⟩

/-- A Euclidean homeomorphism preserving rationality away from one point suffices. -/
theorem rational_homogeneous : HomogeneousSpace PointedRationalExtension :=
  homogeneous_of_cut _ fun _ _ h ↦ h

/-- The same Euclidean homeomorphism preserves irrationality away from that point. -/
theorem irrational_homogeneous : HomogeneousSpace PointedIrrationalExtension :=
  homogeneous_of_cut _ fun _ _ h ↦ not_congr h

end PointedExtension

namespace EverywhereDoubledLine

private def shift (a : ℝ) (x : EverywhereDoubledLine) := pt (coord x + a) (toProd x).2

private theorem continuous_shift (a : ℝ) : Continuous (shift a) := by
  apply continuous_iff.mpr
  intro q
  convert (continuous_chart (shift a q)).comp (continuous_id.add (continuous_const (y := a)))
    using 1
  funext t
  change shift a (chart q t) = chart (shift a q) (t + a)
  by_cases h : t = coord q
  · rw [h, chart_coord]
    exact (chart_coord (shift a q)).symm
  rw [chart_of_ne h, chart_of_ne (show t + a ≠ coord (shift a q) from
    fun he ↦ h (add_right_cancel he))]
  rfl

private def translate (a : ℝ) : EverywhereDoubledLine ≃ₜ EverywhereDoubledLine where
  toFun := shift a
  invFun := shift (-a)
  left_inv x := by
    change pt (coord x + a + -a) (toProd x).2 = x
    rw [add_neg_cancel_right, pt_coord]
  right_inv x := by
    change pt (coord x + -a + a) (toProd x).2 = x
    rw [neg_add_cancel_right, pt_coord]
  continuous_toFun := continuous_shift _
  continuous_invFun := continuous_shift _

private theorem swapContinuous (x y : EverywhereDoubledLine) (h : coord x = coord y)
    [DecidableEq EverywhereDoubledLine] : Continuous (Equiv.swap x y) := by
  have := t1Space
  apply continuous_iff_continuousAt.mpr
  intro z
  have he : coord (Equiv.swap x y z) = coord z := by
    by_cases h₁ : z = x
    · subst z; simpa using h.symm
    by_cases h₂ : z = y
    · subst z; simpa using h
    rw [Equiv.swap_apply_of_ne_of_ne h₁ h₂]
  rw [ContinuousAt, nhds_eq z, tendsto_map'_iff]
  apply (continuous_chart (Equiv.swap x y z) |>.tendsto (coord z) |>.congr' ?_).mono_right
  · rw [← he, chart_coord]
  have hev : ∀ᶠ t in 𝓝 (coord z), t ∉ ({coord x} \ {coord z} : Set ℝ) :=
    ((finite_singleton _).subset sdiff_subset).isClosed.isOpen_compl.mem_nhds (by simp)
  filter_upwards [hev] with t ht
  by_cases ht' : t = coord z
  · rw [ht', Function.comp_apply, chart_coord, ← he, chart_coord]
  have htx : t ≠ coord x := fun h' ↦ ht ⟨h', ht'⟩
  rw [Function.comp_apply, chart_of_ne ht', chart_of_ne (he ▸ ht'),
    Equiv.swap_apply_of_ne_of_ne (x := pt t false) (a := x) (b := y)
      (fun h' ↦ htx (congrArg coord h'))
      (fun h' ↦ htx ((congrArg coord h').trans h.symm))]

/-- Translations and interchanges of individual pairs act transitively. -/
theorem homogeneous : HomogeneousSpace EverywhereDoubledLine := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let e := translate (coord y - coord x)
  have h : coord (e x) = coord y := by
    change coord x + (coord y - coord x) = _
    abel
  have hc := swapContinuous _ _ h
  exact ⟨e.trans ⟨Equiv.swap (e x) y, hc, hc⟩, Equiv.swap_apply_left _ _⟩

end EverywhereDoubledLine

end TopologyByExample

end

end _Consolidated_010
