/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.SuspensionExt
import TopologyByExample.OpenProblems.Resolved.ThirteenVertices
import TopologyByExample.OpenProblems.Resolved.ThirteenCocycle
import TopologyByExample.OpenProblems.Resolved.TwoPointJoins
import all TopologyByExample.OpenProblems.Resolved.MapInequality
import TopologyByExample.OpenProblems.Resolved.JoinAssoc
import TopologyByExample.OpenProblems.Resolved.JoinSpace
import TopologyByExample.OpenProblems.Resolved.JoinSplit
import TopologyByExample.OpenProblems.Resolved.PolyhedronFibre
import TopologyByExample.OpenProblems.Resolved.PolyhedronExtensor
import TopologyByExample.OpenProblems.Resolved.Thresholds
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.KCut
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic

/-!
# The least dimension of a cube with a given dimension modulo a polyhedron

For a compact polyhedron `L` let `m(n)` be the least dimension of a cube whose dimension modulo `L`
is `n`. There is a two-dimensional polyhedron `L` such that the join of two copies of `L` is not
contractible, `m(1) = 2`, and the dimension modulo `L` of the four-dimensional cube is at most one.
So `m(2)` is not `2 m(1)`.

The polyhedron has a nontrivial fundamental group and a trivial first homology group. Its suspension
is an absolute extensor for the spaces of dimension at most three. Therefore the join of `L` with a
circle is an absolute extensor for the four-dimensional cube, so partial maps from the cube to `L`
extend to the complement of a closed set of dimension at most one, for which `L` is an absolute
extensor. Finally `L` contains a sphere as a retract, so the join of two copies of `L` has the
five-dimensional sphere as a retract.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CubeMultiplicity

open QagtPartQ1 ClosedUnions NbhdExtensor JoinRaise JoinCoord JoinAssoc Cocycle Polyhedron
  Modification ConeMap ThirteenVertices TwoPointJoins

/-- The polyhedron. -/
abbrev Pol : Type := GeomRealization cpl

theorem nbhdExt_pol : NbhdExt Pol := nbhdExt_geomRealization isSimplicialComplex_cpl

instance : Nonempty Pol := ⟨vert isSimplicialComplex_cpl 0⟩

theorem ext_two : Ext 2 Pol := by
  intro X _ _ _ hX
  refine isAbsExtensor_of_joined isSimplicialComplex_cpl (fun v w ↦ ?_)
    (DimBasic.coveringDimLe_iff.1 (Decomposition.coveringDimLe_iff_small.2
      (cut_univ_iff_small.1 hX)))
  obtain ⟨γ₁, -⟩ := exists_segment isSimplicialComplex_cpl (star_mem v)
  obtain ⟨γ₂, -⟩ := exists_segment isSimplicialComplex_cpl (star_mem w)
  exact ⟨γ₁.symm.trans γ₂⟩

theorem isRetractOf_swap (A B : Type) [TopologicalSpace A] [TopologicalSpace B] :
    IsRetractOf (TopJoin A B) (TopJoin B A) := by
  obtain ⟨e⟩ := JoinDim.nonempty_homeomorph_swap (L₁ := A) (L₂ := B)
  exact ⟨e.symm, e, e.symm.continuous, e.continuous, e.symm_apply_apply⟩

theorem retract_trans {A B C : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace C] (h : IsRetractOf A B) (h' : IsRetractOf B C) : IsRetractOf A C := by
  obtain ⟨r, s, hr, hs, hrs⟩ := h
  obtain ⟨r', s', hr', hs', hrs'⟩ := h'
  exact ⟨r ∘ r', s' ∘ s, hr.comp hr', hs'.comp hs, fun a ↦ (congrArg r (hrs' _)).trans (hrs a)⟩

/-- The join with a circle is an absolute extensor in dimension four. -/
theorem ext_circle {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    (hX : Cut 5 (univ : Set X)) : IsAbsExtensor X (TopJoin Pol (TopJoin Bool Bool)) := by
  have h1 : Ext 4 (TopJoin Bool Pol) :=
    ext_suspension isSimplicialComplex_cpl (fun _ hs ↦ card_le hs) star_mem rigid
  have hb := nbhdExt_bool
  have : Nonempty (TopJoin Bool Pol) := ⟨mk false (Classical.arbitrary _) 0⟩
  have : MetrizableSpace (TopJoin Bool Pol) := JoinCoord.metrizableSpace
  have : MetrizableSpace (TopJoin Pol Bool) := JoinCoord.metrizableSpace
  have h2 : Ext 5 (TopJoin Bool (TopJoin Bool Pol)) :=
    Ext.join hb (nbhdExt_join hb nbhdExt_pol) h1
  refine IsRetractOf.isAbsExtensor ?_ (h2 X hX)
  exact retract_trans (isRetractOf_assoc (N := Pol) (M := Bool) (P := Bool))
    (retract_trans (isRetractOf_swap _ _) (IsRetractOf.join (isRetractOf_swap _ _)))

/-- The join of two copies is an absolute extensor in dimension four. -/
theorem ext_join {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    (hX : Cut 5 (univ : Set X)) : IsAbsExtensor X (TopJoin Pol Pol) := by
  have hb := nbhdExt_bool
  refine isAbsExtensor_join nbhdExt_pol nbhdExt_pol fun F φ hF hφ ↦ ?_
  obtain ⟨U, g, hU, hFU, hg, hgφ⟩ := nbhdExt_pol _ F φ hF hφ
  have : Nonempty (TopJoin Bool Bool) := ⟨mk false false 0⟩
  have : MetrizableSpace (TopJoin Bool Bool) := JoinCoord.metrizableSpace
  obtain ⟨E, φ', hE, hFE, hφ', hφφ, hEL⟩ := JoinSplit.exists_split (nbhdExt_join hb hb)
    (ext_circle hX) hF hU hFU hg
  have : CompactSpace E := isCompact_iff_compactSpace.1 hE.isCompact
  exact ⟨E, φ', hE, ext_two E (cut_of_lDimLe hb (n := 1) hEL), hFE.symm, hφ', hφφ.trans hgφ⟩

/-! ### The join is not contractible -/

/-- The polyhedron has a sphere as a retract. -/
theorem isRetractOf_sphere : IsRetractOf (TopJoin Bool (TopJoin Bool Bool)) Pol := by
  have hb := nbhdExt_bool
  have : Nonempty (TopJoin Bool Bool) := ⟨mk false false 0⟩
  have : MetrizableSpace (TopJoin Bool Bool) := JoinCoord.metrizableSpace
  let v₁ : Bool → Fin 13 := fun b ↦ if b then 12 else 11
  let v₂ : Bool → Fin 13 := fun b ↦ if b then 1 else 5
  let v₃ : Bool → Fin 13 := fun b ↦ if b then 4 else 0
  obtain ⟨g, hg, hgm⟩ := (emb_vertices (v := v₂) (by decide)).join
    (emb_vertices (v := v₃) (by decide)) (by decide)
  obtain ⟨h, hh, hhm⟩ := (emb_vertices (v := v₁) (by decide)).join hg (by decide)
  have hmem : ∀ z, h z ∈ GeomRealization cpl := fun z ↦ by
    refine ⟨hh.nonneg z, hh.sum z, ?_⟩
    obtain ⟨a, y, t, rfl⟩ := exists_mk z
    obtain ⟨b, c, s, rfl⟩ := exists_mk y
    have key : ∀ a b c, ∃ p ∈ trl, ({v₁ a, v₂ b, v₃ c} : Finset (Fin 13)) ⊆ fin p := by
      decide +kernel
    refine ⟨_, mem_cpl_of (key a b c), fun k hk ↦ ?_⟩
    by_contra hk'
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hk'
    refine hk ?_
    rw [hhm, hgm, Pi.single_eq_of_ne hk'.1, Pi.single_eq_of_ne hk'.2.1,
      Pi.single_eq_of_ne hk'.2.2]
    ring
  let e : TopJoin Bool (TopJoin Bool Bool) → Pol := fun z ↦ ⟨h z, hmem z⟩
  have he : IsClosedEmbedding e := (hh.cont.subtype_mk _).isClosedEmbedding fun z z' hz ↦
    hh.inj (congrArg Subtype.val hz)
  have hd : Cut 3 (univ : Set Pol) := cut_univ_iff_small.2 (small_geomRealization fun _ ↦ card_le)
  have hS : Ext 3 (TopJoin Bool (TopJoin Bool Bool)) :=
    Ext.join hb (nbhdExt_join hb hb) (Ext.join hb hb (ext_one hb))
  let e' := he.isEmbedding.toHomeomorph
  obtain ⟨r, hr, hre⟩ := hS Pol hd (range e) he.isClosed_range e'.symm e'.symm.continuous
  exact ⟨r, e, hr, he.continuous, fun z ↦
    (hre ⟨e z, mem_range_self z⟩).trans (e'.symm_apply_apply z)⟩

theorem not_isContractibleSpace : ¬ IsContractibleSpace (TopJoin Pol Pol) := by
  rintro ⟨w, H, hH, hH0, hH1⟩
  have hb := nbhdExt_bool
  have hM : NbhdExt (TopJoin Pol Pol) := nbhdExt_join nbhdExt_pol nbhdExt_pol
  have : Nonempty (TopJoin Bool Bool) := ⟨mk false false 0⟩
  have : MetrizableSpace (TopJoin Bool Bool) := JoinCoord.metrizableSpace
  have : Nonempty (TopJoin Bool (TopJoin Bool Bool)) := ⟨mk false (Classical.arbitrary _) 0⟩
  have : MetrizableSpace (TopJoin Bool (TopJoin Bool Bool)) := JoinCoord.metrizableSpace
  have h1 := isRetractOf_sphere
  have hM5 : IsAbsExtensor (Fin 6 → I) (TopJoin Pol Pol) := by
    classical
    intro F hF f hf
    let φ : (Fin 6 → I) → TopJoin Pol Pol := fun x ↦ if hx : x ∈ F then f ⟨x, hx⟩ else w
    have hφ : ∀ x : F, φ x = f x := fun x ↦ dite_eq_left x.property
    have hφF : ContinuousOn φ F := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hf using 1
      exact funext hφ
    obtain ⟨g, hg, hgf⟩ := exists_extension_of_homotopy hM hF (H := fun z ↦ H (φ z.1, z.2))
      (hH.comp_continuousOn ((hφF.comp continuousOn_fst
        fun (z : (Fin 6 → I) × I) (hz : z ∈ F ×ˢ univ) ↦ hz.1).prodMk continuousOn_snd))
      (G := fun _ ↦ w) continuous_const fun x _ ↦ hH1 _
    exact ⟨g, hg, fun x ↦ (hgf x x.property).trans ((hH0 _).trans (hφ x))⟩
  have h2 : IsRetractOf (TopJoin (TopJoin Bool (TopJoin Bool Bool))
      (TopJoin Bool (TopJoin Bool Bool))) (TopJoin Pol Pol) :=
    retract_trans (retract_trans (IsRetractOf.join h1) (isRetractOf_swap _ _))
      (retract_trans (IsRetractOf.join h1) (isRetractOf_swap _ _))
  have h3 : LDimLe 5 Bool (Fin 6 → I) :=
    @IsRetractOf.isAbsExtensor _ _ _ (_) (_) _ (MapFactor.isRetractOf_iterated hb 2 2)
      (h2.isAbsExtensor hM5)
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval 5 (DimBasic.coveringDimLe_iff.1
    (Decomposition.coveringDimLe_iff_small.2 (cut_univ_iff_small.1 (cut_of_lDimLe hb h3))))

/-- The least dimension of a cube with dimension `n` modulo a polyhedron is not multiplicative. -/
public theorem op4607 : ¬ FedorchukMinimalCubeDimMultiplicative := by
  intro h
  have hcut : ∀ n, Cut (n + 1) (univ : Set (Fin n → I)) := fun n ↦
    cut_univ_iff_small.2 (small_cube n)
  have h1 : Ext 3 (TopJoin Pol Pol) := Ext.join nbhdExt_pol nbhdExt_pol ext_two
  obtain ⟨-, h2, -⟩ := h Pol ⟨13, cpl, isSimplicialComplex_cpl, ⟨Homeomorph.refl _⟩⟩
    not_isContractibleSpace 2 ⟨h1 _ (hcut 2), not_isAbsExtensor_square⟩ (fun k hk ↦ by
      interval_cases k
      · exact ext_one nbhdExt_pol _ (hcut 0)
      · exact ext_two _ (hcut 1)) 2 one_le_two
  exact h2 (ext_join (hcut 4))

end TopologyByExample.OpenProblems.Resolved.CubeMultiplicity
