/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CWPerfectEulerZero
import TopologyByExample.Spaces.CWFrameProjective
import TopologyByExample.Spaces.KleinHigman
import TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen

/-!
# Fundamental groups of fixed-point complexes at Euler characteristic zero

Add a simply connected fixed-point complex of Euler characteristic zero to
a rationally acyclic complex, by identifying their base vertices. The open
cover by the two enlarged summands shows that the retraction to the original
space induces an injection on fundamental groups. Use the real projective
plane for a finite group and the Klein bottle attachment to the Higman complex
for an infinite torsion-free group with nonzero abelianisation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open CategoryTheory Set Function

namespace TopologyByExample.OpenProblems.Resolved.CWEulerGroupAttachments

open CWComplexes CWFrame CWManifolds

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem cover_paths {U V : Set X} [PathConnectedSpace U] [PathConnectedSpace V]
    [PathConnectedSpace (U ∩ V : Set X)] (h : U ∪ V = univ)
    {p : X} (hp : p ∈ U ∩ V) (x : X) :
    ∃ γ : Path p x, (x ∈ U → range γ ⊆ U) ∧ (x ∈ V → range γ ⊆ V) := by
  have aux (S : Set X) [PathConnectedSpace S] (ha : p ∈ S) (hb : x ∈ S) :
      ∃ γ : Path p x, range γ ⊆ S := by
    obtain ⟨γ, hγ⟩ := (joinedIn_iff_joined ha hb).mpr
      (PathConnectedSpace.joined _ _)
    exact ⟨γ, range_subset_iff.mpr hγ⟩
  by_cases hu : x ∈ U
  · by_cases hv : x ∈ V
    · obtain ⟨γ, hγ⟩ := aux _ hp ⟨hu, hv⟩
      exact ⟨γ, fun _ ↦ hγ.trans inter_subset_left, fun _ ↦ hγ.trans inter_subset_right⟩
    obtain ⟨γ, hγ⟩ := aux U hp.1 hu
    exact ⟨γ, fun _ ↦ hγ, fun hx ↦ (hv hx).elim⟩
  obtain ⟨γ, hγ⟩ := aux V hp.2 ((show x ∈ U ∪ V from h.symm ▸ mem_univ x).resolve_left hu)
  exact ⟨γ, fun hx ↦ (hu hx).elim, fun _ ↦ hγ⟩

private theorem loop_in_image {U : Set X} {p : X} (hp : p ∈ U)
    (γ : Path p p) (hγ : range γ ⊆ U) :
    ∃ g, FundamentalGroup.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) ⟨p, hp⟩ g =
      .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) := by
  let δ : Path (⟨p, hp⟩ : U) ⟨p, hp⟩ :=
    ⟨⟨fun t ↦ ⟨γ t, hγ (mem_range_self t)⟩, γ.continuous.subtype_mk _⟩,
      Subtype.ext γ.source, Subtype.ext γ.target⟩
  refine ⟨FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk δ), ?_⟩
  apply End.ext
  change Path.Homotopic.Quotient.mk (δ.map continuous_subtypeVal) = _
  congr 1

private theorem injective_cover [PathConnectedSpace Y] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (h : U ∪ V = univ)
    [SimplyConnectedSpace V] [PathConnectedSpace (U ∩ V : Set X)]
    {p : X} (hp : p ∈ U ∩ V) (r : C(X, Y)) (e : ContinuousMap.HomotopyEquiv U Y)
    (he : e.toFun = r.comp ⟨Subtype.val, continuous_subtypeVal⟩) :
    Injective (FundamentalGroup.map r p) := by
  have : PathConnectedSpace U := pathConnectedSpace_of_homotopyEquiv e
  let q : U := ⟨p, hp.1⟩
  let i := FundamentalGroup.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) q
  let j := FundamentalGroup.map r p
  have bij : Bijective (j.comp i) := by
    have heq : Bijective (FundamentalGroup.map e.toFun q) := by
      have eq : (homotopyEquivFundamentalGroupMulEquiv e q).toMonoidHom =
          FundamentalGroup.map e.toFun q := by
        apply MonoidHom.ext
        intro ⟨a⟩
        refine Quotient.inductionOn a fun γ ↦ ?_
        change FundamentalGroup.mapOfEq e.toFun rfl _ = _
        rw [FundamentalGroup.mapOfEq_apply]
        rfl
      rw [← eq]
      exact (homotopyEquivFundamentalGroupMulEquiv e q).bijective
    rw [he] at heq
    have eq : j.comp i =
        FundamentalGroup.map (r.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X))) q := by
      apply MonoidHom.ext
      intro ⟨a⟩
      exact Quotient.inductionOn a fun _ ↦ rfl
    exact eq.symm ▸ heq
  let φ := MulEquiv.ofBijective (j.comp i) bij
  let m := i.comp (φ.symm.toMonoidHom.comp j)
  have eq : m = MonoidHom.id _ := by
    apply AsphericalUnion.fundamentalGroup_hom_ext_of_cover hU hV h (cover_paths h hp)
    · intro γ hγ
      obtain ⟨g, hg⟩ := loop_in_image hp.1 γ hγ
      erw [← hg]
      exact congrArg i (φ.symm_apply_apply g)
    · intro γ hγ
      obtain ⟨g, hg⟩ := loop_in_image hp.2 γ hγ
      erw [← hg, Subsingleton.elim g 1, map_one, map_one]
  exact LeftInverse.injective (f := j) (g := i.comp φ.symm.toMonoidHom)
    (fun g ↦ DFunLike.congr_fun eq g)

open WedgeAt in
private theorem injective_wedge (a b : Wedge.Based) [PathConnectedSpace a.X]
    [SimplyConnectedSpace b.X] (x : (a.join b).X) :
    ∃ f : FundamentalGroup (a.join b).X x →* FundamentalGroup a.X a.pt, Injective f := by
  let U := wedgeRegion a.pt b.pt univ b.U
  let V := wedgeRegion a.pt b.pt a.U univ
  have hu : IsOpen U := isOpen_univ.inter (b.opened.preimage continuous_retractRight)
  have hv : IsOpen V := (a.opened.preimage continuous_retractLeft).inter isOpen_univ
  have : SimplyConnectedSpace V :=
    (regionSwap.toHomotopyEquiv.trans
      (regionHomotopyEquivLeft (x := b.pt) a.mem a.contraction)).simplyConnectedSpace_iff.mpr
        inferInstance
  have : ContractibleSpace (U ∩ V : Set (WedgeAt a.X b.X a.pt b.pt)) :=
    region_inter (x := a.pt) (y := b.pt) (A := a.U) (B := b.U) ▸
      regionContractible a.mem b.mem a.contraction b.contraction
  have : PathConnectedSpace (a.join b).X := pathConnectedSpace_of_summands
  let p : (a.join b).X := WedgeAt.glue
  have hp : p ∈ U ∩ V := ⟨⟨mem_univ _, b.mem⟩, ⟨a.mem, mem_univ _⟩⟩
  let r : C((a.join b).X, a.X) := ⟨retractLeft, continuous_retractLeft⟩
  let φ := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x p
  have hi := injective_cover hu hv (region_cover a.mem b.mem) hp r
    (regionHomotopyEquivLeft (x := a.pt) b.mem b.contraction) rfl
  exact ⟨(FundamentalGroup.map r p).comp φ.toMonoidHom, hi.comp φ.injective⟩

attribute [local instance] positive_nonempty

private theorem attach (a : Wedge.Based) (hr : RationallyAcyclicSpace a.X)
    (hn : ¬ TrivialFirstHomologySpace a.X) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), CWComplexSpace Z ∧ PreconnectedSpace Z ∧
      CompactSpace Z ∧ (∀ x : Z, ∃ f : FundamentalGroup Z x →* FundamentalGroup a.X a.pt,
        Injective f) ∧ (FiniteFundamentalGroupSpace Z → FiniteFundamentalGroupSpace a.X) ∧
      ¬ TrivialFirstHomologySpace Z ∧ EulerCharacteristicZeroSpace Z ∧ FixedPointProperty Z := by
  let b := Wedge.bouquet P
  have : SimplyConnectedSpace b.X := zero_simple
  have : PathConnectedSpace a.X := hr.pathConnected
  have : CWComplexSpace a.X := a.cw
  let i : C(a.X, (a.join b).X) := ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩
  let r : C((a.join b).X, a.X) := ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩
  refine ⟨(a.join b).X, inferInstance, (a.join b).cw,
    WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstanceAs (PreconnectedSpace a.X), zero_connected⟩,
    (a.join b).compact, injective_wedge a b,
    finiteFundamentalGroupSpace_of_retract i r WedgeAt.retractLeft_inl,
    fun h ↦ hn (trivialFirstHomology_of_retract i r WedgeAt.retractLeft_inl h), ?_,
    a.join_fpp b cw_compact_rationallyAcyclic_fixedPointProperty zero_fixed⟩
  exact (Homeomorph.eulerCharacteristicZeroSpace_iff
    (WedgeAt.swapHomeomorph : (a.join b).X ≃ₜ (b.join a).X)).mpr
      (CWPerfectEulerZero.join_zero a hr)

/-- TBE-OP-11638, using a projective plane to supply the nontrivial finite group. -/
public theorem op11638 : FrontierMined.CWObstructionRowMUA11638 := by
  obtain ⟨Z, t, hc, hp, hk, hi, -, hn, he, hf⟩ :=
    attach Projective.plane realProjectivePlane_rationallyAcyclic
      realProjectivePlane_not_trivialFirstHomology
  refine ⟨Z, t, hc, hp, hk, fun _ ↦ hn simplyConnected_trivialFirstHomology,
    ⟨fun x ↦ ?_⟩, he, hf⟩
  obtain ⟨f, h⟩ := hi x
  have : Finite (FundamentalGroup Projective.plane.X Projective.plane.pt) :=
    realProjectivePlane_finiteFundamentalGroup.out _
  exact Finite.of_injective f h

open FinitePoset.DoubleCylinder.KleinAttachment in
/-- TBE-OP-11738, using the Klein bottle attachment to the Higman complex. -/
public theorem op11738 : FrontierMined.CWObstructionRowMUA11738 := by
  have := KleinHigman.pathConnected
  have : T0Space Model := FinitePoset.t0Space_of_isUpperSet (α := Model)
  let a := @Wedge.initial Model (specializationOrder _) (Fintype.ofFinite _)
    (inferInstanceAs (Nonempty KleinHigman.Space))
  obtain ⟨Z, t, hc, hp, hk, hi, hfin, hn, he, hf⟩ :=
    attach a KleinHigman.rational KleinHigman.first
  refine ⟨Z, t, hc, hp, hk, fun h ↦ KleinHigman.infinite (hfin h),
    ⟨fun x g n hn' hg ↦ ?_⟩, hn, he, hf⟩
  obtain ⟨f, h⟩ := hi x
  apply h
  rw [map_one]
  have ht : TorsionFreeFundamentalGroupSpace a.X := KleinHigman.torsionFree
  exact ht.out a.pt (f g) n hn' (by rw [← map_pow, hg, map_one])

end TopologyByExample.OpenProblems.Resolved.CWEulerGroupAttachments
