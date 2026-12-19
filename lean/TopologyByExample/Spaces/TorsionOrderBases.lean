/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.AbelianOrderBases
public import TopologyByExample.Theorems.WedgeHomology

/-!
# Adjoining the acyclic binary icosahedral complex to a finite order complex

At vertices, a wedge of two finite order complexes still has finitely many representatives
under isotopies. The two enlarged summands meet in the wedge of their open stars. Thus
adjoining the acyclic binary icosahedral complex at a vertex preserves rational homology
and torsion-freeness of integral homology. Its fundamental group embeds as a retract.

The wedge arguments adapt Deklan Webster's constructions in WedgeHomology and
CircleWedgeGadgets, written by Claude Opus 5.5 (Anthropic's AI model) under his direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.TorsionOrderBases

open CWComplexes CWManifolds SphereGadgets IcosahedralSpheres IcosahedralWitnesses

section Homology

open WedgeAt

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The Mayer–Vietoris map is an isomorphism in positive degrees for this cover. -/
theorem mv_bijective {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hc : U ∪ V = univ) [ContractibleSpace (U ∩ V : Set X)] (n : ℕ) :
    Bijective (mayerVietorisOut ℚ U V (n + 1)) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨w, rfl⟩ := (mayerVietoris_exact_mid ℚ hU hV hc (n + 1) z).mp hz
    have : Subsingleton (SingularHomology ℚ (U ∩ V : Set X) (n + 1)) :=
      contractible_singularHomology_subsingleton ℚ (by omega)
    rw [Subsingleton.elim w 0, map_zero]
  · cases n with
    | zero => exact mayerVietorisOut_one_surjective_of_pathConnected_inter ℚ hU hV hc
    | succ n =>
      intro z
      have : Subsingleton (SingularHomology ℚ (U ∩ V : Set X) (n + 1)) :=
        contractible_singularHomology_subsingleton ℚ (by omega)
      exact (mayerVietoris_exact_right ℚ hU hV hc (n + 1) z).mp (Subsingleton.elim _ _)

/-- A rationally acyclic summand contributes no positive-degree rational homology.
The gluing points have open neighbourhoods contracting onto them through pointed maps. -/
def wedgeRationalEquiv [T1Space X] [T1Space Y] [PathConnectedSpace X]
    (hY : RationallyAcyclicSpace Y) {x : X} {y : Y} {A : Set X} {B : Set Y}
    (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B))
    (n : ℕ) : SingularHomology ℚ (WedgeAt X Y x y) n ≃ₗ[ℚ] SingularHomology ℚ X n := by
  rcases n with _ | n
  · have : PathConnectedSpace Y := hY.pathConnected
    have := pathConnectedSpace_of_summands (x := x) (y := y)
    exact (pathConnectedSingularHomologyZeroEquiv ℚ).trans
      (pathConnectedSingularHomologyZeroEquiv ℚ).symm
  let U := wedgeRegion x y univ B
  let V := wedgeRegion x y A univ
  have hU : IsOpen U := isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen V := (hA.preimage continuous_retractLeft).inter isOpen_univ
  have : ContractibleSpace (U ∩ V : Set (WedgeAt X Y x y)) :=
    region_inter (x := x) (y := y) (A := A) (B := B) ▸ regionContractible hx hy cA cB
  have ev : RationallyAcyclicSpace V :=
    (rationallyAcyclicSpace_iff_of_homotopyEquiv
      (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA))).mpr hY
  have := ev.vanish (n + 1) (by omega)
  letI : Unique (SingularHomology ℚ V (n + 1)) := uniqueOfSubsingleton 0
  let e := LinearEquiv.ofBijective _ (mv_bijective hU hV (region_cover hx hy) n)
  exact e.symm.trans (LinearEquiv.prodUnique.trans
    (homotopyEquivSingularHomologyEquiv ℚ (regionHomotopyEquivLeft (x := x) hy cB) (n + 1)))

private theorem transfer_euler
    (e : ∀ n, SingularHomology ℚ X n ≃ₗ[ℚ] SingularHomology ℚ Y n) :
    EulerCharacteristicZeroSpace X → EulerCharacteristicZeroSpace Y := by
  rintro ⟨N, hvan, hfin, hsum⟩
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (e n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (e n)
  · convert hsum using 2 with n _
    rw [(e n).finrank_eq]

end Homology

section Isotopy

open WedgeAt

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}

private theorem continuous_family {Z : Type} [TopologicalSpace Z]
    (f : I × WedgeAt X Y x y → Z) (hl : Continuous fun q : I × X ↦ f (q.1, inl q.2))
    (hr : Continuous fun q : I × Y ↦ f (q.1, inr q.2)) : Continuous f := by
  have ht (z : WedgeAt X Y x y) : Continuous fun t : I ↦ f (t, z) := by
    have hz : z ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
      rw [WedgeAt.range_inl_union_range_inr]
      trivial
    rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact hl.comp (continuous_id.prodMk (continuous_const (y := a)))
    · exact hr.comp (continuous_id.prodMk (continuous_const (y := b)))
  let F : WedgeAt X Y x y → C(I, Z) := fun z ↦ ⟨fun t ↦ f (t, z), ht z⟩
  have hF : Continuous F := by
    apply WedgeAt.continuous_iff.mpr
    exact ⟨ContinuousMap.continuous_of_continuous_uncurry _ (hl.comp continuous_swap),
      ContinuousMap.continuous_of_continuous_uncurry _ (hr.comp continuous_swap)⟩
  exact (ContinuousMap.continuous_uncurry_of_continuous
    (⟨F, hF⟩ : C(WedgeAt X Y x y, C(I, Z)))).comp continuous_swap

private theorem glue_isotopies {F : I → X ≃ₜ X} {G : I → Y ≃ₜ Y}
    (hF : Continuous fun q : I × X ↦ F q.1 q.2) (hG : Continuous fun q : I × Y ↦ G q.1 q.2)
    (f₀ : F 0 = Homeomorph.refl _) (g₀ : G 0 = Homeomorph.refl _)
    (fx : ∀ t, F t x = x) (gy : ∀ t, G t y = y) :
    Continuous (fun q : I × WedgeAt X Y x y ↦
      congrHomeomorph (F q.1) (G q.1) (fx q.1) (gy q.1) q.2) ∧
      congrHomeomorph (F 0) (G 0) (fx 0) (gy 0) = Homeomorph.refl _ := by
  constructor
  · apply continuous_family
    · simp only [congrHomeomorph_inl]
      exact continuous_inl.comp hF
    · simp only [congrHomeomorph_inr]
      exact continuous_inr.comp hG
  · ext z : 1
    have hz : z ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
      rw [WedgeAt.range_inl_union_range_inr]
      trivial
    rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · simp only [congrHomeomorph_inl, f₀, Homeomorph.refl_apply, id_eq]
    · simp only [congrHomeomorph_inr, g₀, Homeomorph.refl_apply, id_eq]

/-- For a wedge of two finite order complexes at vertices, the union of the two finite sets
of simplex representatives is a set of representatives under isotopies fixing the vertex. -/
theorem wedge_reps {α β : Type} [PartialOrder α] [Fintype α] [PartialOrder β] [Fintype β]
    (a : McCord.Realization α) (b : McCord.Realization β)
    (ha : (McCord.Realization.cwSupport a).card = 1)
    (hb : (McCord.Realization.cwSupport b).card = 1) :
    HasFiniteIsotopyReps (WedgeAt (McCord.Realization α) (McCord.Realization β) a b) := by
  refine ⟨inl '' McCord.Realization.reps α ∪ inr '' McCord.Realization.reps β,
    (McCord.Realization.reps_finite.image _).union (McCord.Realization.reps_finite.image _),
    fun z ↦ ?_⟩
  have hz : z ∈ range (inl (x₀ := a) (y₀ := b)) ∪ range inr := by
    rw [WedgeAt.range_inl_union_range_inr]
    trivial
  rcases hz with ⟨u, rfl⟩ | ⟨v, rfl⟩
  · obtain ⟨r, hr, F, hF, hf, h₁, hfix⟩ := McCord.Realization.exists_isotopy u
    have fx (t : I) := hfix t a ha
    have h := glue_isotopies (x := a) (y := b) (F := F) (G := fun _ ↦ Homeomorph.refl _)
      hF continuous_snd hf rfl fx (fun _ ↦ rfl)
    refine ⟨inl r, Or.inl ⟨r, hr, rfl⟩,
      fun t ↦ congrHomeomorph (F t) (Homeomorph.refl _) (fx t) rfl, h.1, h.2, ?_⟩
    exact (congrHomeomorph_inl (F 1) (Homeomorph.refl _) (fx 1)
      (show Homeomorph.refl _ b = b from rfl) r).trans (congrArg inl h₁)
  · obtain ⟨r, hr, G, hG, hg, h₁, hfix⟩ := McCord.Realization.exists_isotopy v
    have gy (t : I) := hfix t b hb
    have h := glue_isotopies (x := a) (y := b) (F := fun _ ↦ Homeomorph.refl _) (G := G)
      continuous_snd hG rfl hg (fun _ ↦ rfl) gy
    refine ⟨inr r, Or.inr ⟨r, hr, rfl⟩,
      fun t ↦ congrHomeomorph (Homeomorph.refl _) (G t) rfl (gy t), h.1, h.2, ?_⟩
    exact (congrHomeomorph_inr (Homeomorph.refl _) (G 1)
      (show Homeomorph.refl _ a = a from rfl) (gy 1) r).trans (congrArg inr h₁)

end Isotopy

/-! ### The wedge of the nine-point order complex and the binary icosahedral complex -/

open AbelianOrderBases

attribute [local instance] Free.cw Free.compact Free.pathConnected Free.nontrivial
  PoincareMinusBall.cw PoincareMinusBall.compact PoincareMinusBall.acyclic

local instance : T2Space Free.Space := Free.cw.t2
local instance : T2Space PoincareMinusBall.Space := PoincareMinusBall.cw.t2
local instance : PathConnectedSpace PoincareMinusBall.Space :=
  PoincareMinusBall.acyclic.pathConnected

/-- The vertex in the nine-point order complex. -/
abbrev left : Free.Space :=
  @Vertex.vertex _ (specializationOrder _) (Fintype.ofFinite _) _

/-- The vertex in the binary icosahedral complex. -/
abbrev right : PoincareMinusBall.Space :=
  @Vertex.vertex _ (specializationOrder _) (Fintype.ofFinite _) _

/-- The nine-point order complex joined at a vertex to the binary icosahedral complex. -/
abbrev Space := WedgeAt Free.Space PoincareMinusBall.Space left right

/-- Identify one zero-cell in each of the two triangulations. -/
theorem cw : CWComplexSpace Space :=
  WedgeAt.cwComplexSpace_of_zeroCells
    (@McCord.Realization.cwComplex _ (specializationOrder _) (Fintype.ofFinite _))
    (@McCord.Realization.cwComplex _ (specializationOrder _) (Fintype.ofFinite _))
    (@Vertex.cell _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.cell _ (specializationOrder _) (Fintype.ofFinite _) _)

/-- Compactness follows from the two summands. -/
theorem compact : CompactSpace Space := WedgeAt.compactSpace_iff.mpr ⟨Free.compact,
  PoincareMinusBall.compact⟩

/-- Both path-connected summands meet at the common vertex. -/
theorem pathConnected : PathConnectedSpace Space := WedgeAt.pathConnectedSpace_of_summands

/-- The left summand has at least two points. -/
theorem nontrivial : Nontrivial Space := WedgeAt.nontrivial_of_left

/-- The isotopies on either summand fix all vertices. -/
theorem reps : HasFiniteIsotopyReps Space :=
  @wedge_reps _ _ (specializationOrder _) (Fintype.ofFinite _) (specializationOrder _)
    (Fintype.ofFinite _) left right
    (@Vertex.vertex_card _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.vertex_card _ (specializationOrder _) (Fintype.ofFinite _) _)

private def inclLeft : C(Free.Space, Space) := ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩

private def retrLeft : C(Space, Free.Space) :=
  ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩

private def inclRight : C(PoincareMinusBall.Space, Space) := ⟨WedgeAt.inr, WedgeAt.continuous_inr⟩

private def retrRight : C(Space, PoincareMinusBall.Space) :=
  ⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩

private theorem retract_left : LeftInverse retrLeft inclLeft := WedgeAt.retractLeft_inl

private theorem retract_right : LeftInverse retrRight inclRight := WedgeAt.retractRight_inr

/-- The left summand is a retract with infinite fundamental group. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space := fun h ↦
  Free.infinite (finiteFundamentalGroupSpace_of_retract inclLeft retrLeft retract_left h)

/-- The right summand is a retract with nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space := fun h ↦
  K.not_abelian (abelianFundamentalGroupSpace_of_retract inclRight retrRight retract_right
    (h := h))

/-- A finite-order element survives from the right summand. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Space := fun h ↦
  K.not_torsionFree (torsionFreeFundamentalGroupSpace_of_retract inclRight retrRight
    retract_right (hY := h))

/-- A nonzero first homology class survives from the left summand. -/
theorem first : ¬TrivialFirstHomologySpace Space := fun h ↦
  Free.notTrivialFirst (trivialFirstHomology_of_retract inclLeft retrLeft retract_left h)

/-- The open stars of the chosen vertices contract onto them. -/
theorem homology : TorsionFreeHomologySpace Space :=
  WedgeAt.torsionFreeHomologySpace_of_contractions Free.homology acyclic_torsionFreeHomology
    (@McCord.Realization.isOpen_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@McCord.Realization.isOpen_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.vertex_mem_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.vertex_mem_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.contraction _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.contraction _ (specializationOrder _) (Fintype.ofFinite _) _)

/-- The right summand is acyclic, so the Euler characteristic is that of the left summand. -/
theorem euler : ¬EulerCharacteristicZeroSpace Space := by
  intro h
  apply Free.euler
  refine transfer_euler (X := Space) ?_ h
  exact wedgeRationalEquiv (acyclic_rationallyAcyclic (h := PoincareMinusBall.acyclic))
    (@McCord.Realization.isOpen_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@McCord.Realization.isOpen_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.vertex_mem_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.vertex_mem_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.contraction _ (specializationOrder _) (Fintype.ofFinite _) _)
    (@Vertex.contraction _ (specializationOrder _) (Fintype.ofFinite _) _)

end TopologyByExample.TorsionOrderBases
