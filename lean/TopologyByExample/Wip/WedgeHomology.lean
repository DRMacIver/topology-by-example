/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.SuspensionSphereGadgets
public import TopologyByExample.Spaces.RigidBouquetPlane
public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
public import TopologyByExample.Theorems.RigidCountableHomotopy

/-!
# Homology of wedges joined at contractible neighbourhoods

Let `X ∨ Y` be joined at `x` and `y`, where `x` and `y` have open neighbourhoods that contract
onto them keeping them fixed. Enlarging each summand by such a neighbourhood of the other
basepoint gives an open cover of the wedge whose pieces are homotopy equivalent to the summands
and meet in a contractible set, so Mayer–Vietoris gives:

* the wedge is rationally acyclic when both summands are;
* the wedge has trivial first homology when both summands have.

Such contractions exist at a vertex of the realization of a finite poset (the open star) and at
a cone point of a suspension (the open cone). Finite fundamental groups pass to retracts.

These apply to `B = (K ∨ K) ∨ ΣRP²`, where `K` is the acyclic binary icosahedral 2-complex,
joined at a vertex of the triangulation of `K ∨ K` and a cone point of the suspended projective
plane: `B` is a compact connected CW-complex, rationally acyclic with trivial first homology, its
fundamental group is infinite, nonabelian and has torsion (`K ∨ K` is a retract), and its
homology has torsion (`ΣRP²` is a retract).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

universe u

namespace TopologyByExample

open CWComplexes CWManifolds

/-- Finite fundamental groups pass to retracts. -/
theorem finiteFundamentalGroupSpace_of_retract {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (i : C(X, Y)) (r : C(Y, X)) (hri : LeftInverse r i)
    (h : FiniteFundamentalGroupSpace Y) : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦
    have := h.out (i x)
    Finite.of_injective _ (fundamental_leftInverse i r hri x).injective⟩

namespace WedgeAt

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}

/-- A wedge of path-connected spaces is path-connected. -/
theorem pathConnectedSpace_of_summands [PathConnectedSpace X] [PathConnectedSpace Y] :
    PathConnectedSpace (WedgeAt X Y x y) :=
  ⟨inferInstance, (pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩).joined⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- The summands, enlarged by neighbourhoods of the other basepoint, cover the wedge. -/
theorem region_cover {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B) :
    wedgeRegion x y univ B ∪ wedgeRegion x y A univ = univ := by
  apply eq_univ_of_forall
  intro z
  have hz : z ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
    rw [range_inl_union_range_inr]; trivial
  rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · exact Or.inl (by simp [wedgeRegion, hy])
  · exact Or.inr (by simp [wedgeRegion, hx])

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- The two enlarged summands meet in the wedge of the two neighbourhoods. -/
theorem region_inter {A : Set X} {B : Set Y} :
    wedgeRegion x y univ B ∩ wedgeRegion x y A univ = wedgeRegion x y A B := by
  simp only [wedgeRegion, preimage_univ, subset_univ, inf_of_le_right, inf_of_le_left,
    inter_comm]

/-- **Rational acyclicity of a wedge** at points with contractible neighbourhoods. -/
theorem rationallyAcyclicSpace_of_contractions [T1Space X] [T1Space Y]
    (hX : RationallyAcyclicSpace X) (hY : RationallyAcyclicSpace Y)
    {A : Set X} {B : Set Y} (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B)) :
    RationallyAcyclicSpace (WedgeAt X Y x y) := by
  have hU : IsOpen (wedgeRegion x y univ B) :=
    isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen (wedgeRegion x y A univ) :=
    (hA.preimage continuous_retractLeft).inter isOpen_univ
  have : ContractibleSpace
      (wedgeRegion x y univ B ∩ wedgeRegion x y A univ : Set (WedgeAt X Y x y)) :=
    region_inter (x := x) (y := y) (A := A) (B := B) ▸ regionContractible hx hy cA cB
  have : PathConnectedSpace X := hX.pathConnected
  have : PathConnectedSpace Y := hY.pathConnected
  have := pathConnectedSpace_of_summands (x := x) (y := y)
  exact rationallyAcyclicSpace_of_open_cover hU hV (region_cover hx hy)
    ((CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv
      (regionHomotopyEquivLeft (x := x) hy cB)).2 hX)
    ((CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv
      (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA))).2 hY)

/-- **Trivial first homology of a wedge** at points with contractible neighbourhoods. -/
theorem trivialFirstHomologySpace_of_contractions [T1Space X] [T1Space Y]
    (hX : TrivialFirstHomologySpace X) (hY : TrivialFirstHomologySpace Y)
    {A : Set X} {B : Set Y} (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B)) :
    TrivialFirstHomologySpace (WedgeAt X Y x y) := by
  have hU : IsOpen (wedgeRegion x y univ B) :=
    isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen (wedgeRegion x y A univ) :=
    (hA.preimage continuous_retractLeft).inter isOpen_univ
  have : ContractibleSpace
      (wedgeRegion x y univ B ∩ wedgeRegion x y A univ : Set (WedgeAt X Y x y)) :=
    region_inter (x := x) (y := y) (A := A) (B := B) ▸ regionContractible hx hy cA cB
  have hsurj := mayerVietorisOut_one_surjective_of_pathConnected_inter ℤ hU hV
    (region_cover hx hy)
  have : Subsingleton (SingularHomology ℤ (wedgeRegion x y univ B : Set (WedgeAt X Y x y)) 1) :=
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv
      (regionHomotopyEquivLeft (x := x) hy cB)).2 hX).out
  have : Subsingleton (SingularHomology ℤ (wedgeRegion x y A univ : Set (WedgeAt X Y x y)) 1) :=
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv
      (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA))).2 hY).out
  exact ⟨hsurj.subsingleton⟩

/-- **Torsion-free homology of a wedge** at points with contractible neighbourhoods: in positive
degrees every class of the wedge comes from the two enlarged summands, and a torsion relation there
comes from the contractible intersection, so it is trivial. -/
theorem torsionFreeHomologySpace_of_contractions [T1Space X] [T1Space Y]
    (hX : TorsionFreeHomologySpace X) (hY : TorsionFreeHomologySpace Y)
    {A : Set X} {B : Set Y} (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B)) :
    TorsionFreeHomologySpace (WedgeAt X Y x y) := by
  have hU : IsOpen (wedgeRegion x y univ B) :=
    isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen (wedgeRegion x y A univ) :=
    (hA.preimage continuous_retractLeft).inter isOpen_univ
  have hcov := region_cover (x := x) (y := y) hx hy
  have : ContractibleSpace
      (wedgeRegion x y univ B ∩ wedgeRegion x y A univ : Set (WedgeAt X Y x y)) :=
    region_inter (x := x) (y := y) (A := A) (B := B) ▸ regionContractible hx hy cA cB
  have hUt := ((torsionFreeHomologySpace_iff_of_homotopyEquiv
    (regionHomotopyEquivLeft (x := x) hy cB)).2 hX).out
  have hVt := ((torsionFreeHomologySpace_iff_of_homotopyEquiv
    (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA))).2 hY).out
  refine ⟨fun n z k hk hz ↦ ?_⟩
  rcases n with _ | n
  · exact singularHomology_zero_torsionFree z k hk hz
  have hsub : Subsingleton (SingularHomology ℤ
      (wedgeRegion x y univ B ∩ wedgeRegion x y A univ : Set (WedgeAt X Y x y)) (n + 1)) :=
    contractible_singularHomology_subsingleton ℤ (by omega)
  have hsurj : Surjective (mayerVietorisOut ℤ (wedgeRegion x y univ B)
      (wedgeRegion x y A univ) (n + 1)) := by
    rcases n with _ | n
    · exact mayerVietorisOut_one_surjective_of_pathConnected_inter ℤ hU hV hcov
    · intro w
      have : Subsingleton (SingularHomology ℤ
          (wedgeRegion x y univ B ∩ wedgeRegion x y A univ : Set (WedgeAt X Y x y)) (n + 1)) :=
        contractible_singularHomology_subsingleton ℤ (by omega)
      exact (mayerVietoris_exact_right ℤ hU hV hcov (n + 1) w).mp (Subsingleton.elim _ _)
  obtain ⟨⟨a, b⟩, rfl⟩ := hsurj z
  have hker : mayerVietorisOut ℤ _ _ (n + 1) (k • (a, b)) = 0 := by rw [map_nsmul]; exact hz
  obtain ⟨c, hc⟩ := (mayerVietoris_exact_mid ℤ hU hV hcov (n + 1) _).mp hker
  rw [Subsingleton.elim c 0, map_zero] at hc
  have ha : a = 0 := hUt (n + 1) a k hk (by simpa using (congrArg Prod.fst hc).symm)
  have hb : b = 0 := hVt (n + 1) b k hk (by simpa using (congrArg Prod.snd hc).symm)
  subst ha hb
  exact map_zero _

section Stabilizer

variable {x' : X} {y' : Y}

theorem congrHomeomorph_inl (f : X ≃ₜ X) (g : Y ≃ₜ Y) (hf : f x = x') (hg : g y = y') (a : X) :
    congrHomeomorph f g hf hg (inl a) = inl (f a) :=
  paste_inl _ _ a

theorem congrHomeomorph_inr (f : X ≃ₜ X) (g : Y ≃ₜ Y) (hf : f x = x') (hg : g y = y') (b : Y) :
    congrHomeomorph f g hf hg (inr b) = inr (g b) :=
  paste_inr _ _ (by simp only [comp_apply, hf, inl_base, hg, inr_base]) b

/-- The stabilizer of the joining point contains the wedges of homeomorphisms of the summands
fixing their basepoints, so it has finitely many orbits when both basepoint stabilizers do. -/
theorem finiteStabilizerOrbits_inl (hx : FiniteStabilizerOrbits x)
    (hy : FiniteStabilizerOrbits y) : FiniteStabilizerOrbits (inl x : WedgeAt X Y x y) := by
  obtain ⟨S, hS, hSx⟩ := hx
  obtain ⟨T, hT, hTy⟩ := hy
  refine ⟨inl '' S ∪ inr '' T, (hS.image _).union (hT.image _), fun z ↦ ?_⟩
  have hz : z ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
    rw [range_inl_union_range_inr]; trivial
  rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · obtain ⟨c, hc, f, hf, hfc⟩ := hSx a
    exact ⟨inl c, Or.inl ⟨c, hc, rfl⟩, congrHomeomorph f (Homeomorph.refl Y) hf rfl,
      (congrHomeomorph_inl f (Homeomorph.refl Y) hf rfl x).trans (congrArg inl hf),
      (congrHomeomorph_inl f (Homeomorph.refl Y) hf rfl c).trans (congrArg inl hfc)⟩
  · obtain ⟨c, hc, g, hg, hgc⟩ := hTy b
    exact ⟨inr c, Or.inr ⟨c, hc, rfl⟩, congrHomeomorph (Homeomorph.refl X) g rfl hg,
      congrHomeomorph_inl (Homeomorph.refl X) g rfl hg x,
      (congrHomeomorph_inr (Homeomorph.refl X) g rfl hg c).trans (congrArg inr hgc)⟩

end Stabilizer

section CW

variable (cx : Topology.CWComplex (univ : Set X)) (cy : Topology.CWComplex (univ : Set Y))
  (ix : cx.cell 0) (iy : cy.cell 0)

/-- The CW structure on two Hausdorff CW-complexes joined at `0`-cells: the cells of the left
summand together with those of the right summand other than its chosen `0`-cell. -/
@[instance_reducible]
def cwComplex :
    Topology.CWComplex (univ : Set (WedgeAt X Y (cx.map 0 ix 0) (cy.map 0 iy 0))) :=
  { cell := wedgeCell cx cy iy
    map := wedgeMap cx cy ix iy
    source_eq := by
      rintro n (i | j)
      · exact cx.source_eq n i
      · exact cy.source_eq n j.val
    continuousOn := by
      rintro n (i | j)
      · exact continuous_inl.comp_continuousOn (cx.continuousOn n i)
      · exact continuous_inr.comp_continuousOn (cy.continuousOn n j.val)
    continuousOn_symm := by
      rintro n (i | j)
      · exact (cx.continuousOn_symm n i).comp continuous_retractLeft.continuousOn
          (fun _ ⟨x, hx, h⟩ ↦ h ▸ (show retractLeft (inl x) ∈ _ from
            (retractLeft_inl x).symm ▸ hx))
      · exact (cy.continuousOn_symm n j.val).comp continuous_retractRight.continuousOn
          (fun _ ⟨y, hy, h⟩ ↦ h ▸ (show retractRight (inr y) ∈ _ from
            (retractRight_inr y).symm ▸ hy))
    pairwiseDisjoint' := cwWedgeDisjoint cx cy ix iy
    mapsTo' := by
      rintro n (i | j)
      · exact liftCWMapsTo cx (wedgeCell cx cy iy) (fun n c ↦ wedgeMap cx cy ix iy n c)
          (fun _ ↦ Sum.inl) inl (wedgeMap_left cx cy ix iy) n i
      · exact liftCWMapsTo cy (wedgeCell cx cy iy) (fun n c ↦ wedgeMap cx cy ix iy n c)
          (rightWedgeIndex cx cy ix iy) inr (wedgeMap_right cx cy ix iy) n j.val
    closed' := by
      intro A _ hA
      rw [isClosed_iff]
      constructor
      · refine cx.closed' _ (subset_univ _) (fun n i ↦ ?_)
        apply isClosed_inter_cell_of_isClosed_lift inl continuous_inl inl_injective
        rw [image_image]
        exact hA n (.inl i)
      · refine cy.closed' _ (subset_univ _) (fun n j ↦ ?_)
        apply isClosed_inter_cell_of_isClosed_lift inr continuous_inr inr_injective
        have hmap : ⇑(wedgeMap cx cy ix iy n (rightWedgeIndex cx cy ix iy n j)) =
            (fun w ↦ inr (cy.map n j w)) := funext (wedgeMap_right cx cy ix iy n j)
        rw [image_image, ← hmap]
        exact hA n (rightWedgeIndex cx cy ix iy n j)
    union' := by
      apply eq_univ_of_forall
      intro z
      have hz : z ∈ range (inl (x₀ := cx.map 0 ix 0) (y₀ := cy.map 0 iy 0)) ∪ range inr := by
        rw [range_inl_union_range_inr]; trivial
      rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · have hx : x ∈ ⋃ (n : ℕ) (i : cx.cell n), cx.map n i '' Metric.closedBall 0 1 := by
          rw [cx.union']; trivial
        obtain ⟨n, i, w, hw, rfl⟩ := by simpa only [mem_iUnion, mem_image] using hx
        exact mem_iUnion₂.mpr ⟨n, .inl i, w, hw, rfl⟩
      · have hy : y ∈ ⋃ (n : ℕ) (j : cy.cell n), cy.map n j '' Metric.closedBall 0 1 := by
          rw [cy.union']; trivial
        obtain ⟨n, j, w, hw, rfl⟩ := by simpa only [mem_iUnion, mem_image] using hy
        exact mem_iUnion₂.mpr ⟨n, rightWedgeIndex cx cy ix iy n j, w, hw,
          wedgeMap_right cx cy ix iy n j w⟩ }

/-- An arc attached at the joining point of a wedge of Hausdorff CW-complexes joined at
`0`-cells is a CW-complex: the joining point is a `0`-cell of `WedgeAt.cwComplex`. -/
theorem cwStick_inl_cwComplexSpace [T2Space X] [T2Space Y] :
    CWComplexSpace (CWStick (WedgeAt X Y (cx.map 0 ix 0) (cy.map 0 iy 0))
      (inl (cx.map 0 ix 0))) := by
  have : T2Space (CWWedge cx cy ix iy) :=
    (t2Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩
  exact cwStick_cwComplexSpace_of_zeroCell (cwComplex cx cy ix iy) (.inl ix)

end CW

end WedgeAt

/-! ### Contractions at a vertex and at a cone point -/

namespace McCord.Realization

variable {α : Type} [PartialOrder α] [Fintype α]

/-- The open star of an element: the points with positive weight there. -/
def openStar (a : α) : Set (Realization α) := {w | 0 < w.val a}

theorem isOpen_openStar (a : α) : IsOpen (openStar a) :=
  isOpen_lt continuous_const ((continuous_apply a).comp continuous_subtypeVal)

/-- A point with all its weight at `a` has no weight elsewhere. -/
theorem val_eq_zero_of_val_eq_one {p : Realization α} {a : α} (hp : p.val a = 1) {b : α}
    (hb : b ≠ a) : p.val b = 0 := by
  classical
  have hsum := p.property.2.1
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ a), hp, add_eq_left] at hsum
  exact (Finset.sum_eq_zero_iff_of_nonneg (fun c _ ↦ p.property.1 c)).mp hsum b
    (Finset.mem_erase.mpr ⟨hb, Finset.mem_univ b⟩)

/-- The straight segment from `p` to `w` in barycentric coordinates. -/
def segment (p w : Realization α) (a : α) (hp : p.val a = 1) (hw : 0 < w.val a) (t : I) :
    Realization α :=
  ⟨fun b ↦ t * w.val b + (1 - t) * p.val b, fun b ↦ by
    have := p.property.1 b
    have := w.property.1 b
    have := t.property.1
    have := t.property.2
    positivity, by
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, w.property.2.1,
      p.property.2.1]
    ring, by
    have key (b : α) (h : 0 < (t : ℝ) * w.val b + (1 - t) * p.val b) : 0 < w.val b := by
      by_contra hn
      have hwb : w.val b = 0 := le_antisymm (not_lt.mp hn) (w.property.1 b)
      by_cases hba : b = a
      · subst hba; exact hn hw
      · rw [hwb, val_eq_zero_of_val_eq_one hp hba] at h
        simp at h
    intro b c hb hc
    exact w.property.2.2 (key b hb) (key c hc)⟩

theorem segment_mem_openStar (p w : Realization α) (a : α) (hp : p.val a = 1) (hw : 0 < w.val a)
    (t : I) : segment p w a hp hw t ∈ openStar a := by
  change 0 < (t : ℝ) * w.val a + (1 - t) * p.val a
  rw [hp]
  have := t.property.1
  have := t.property.2
  by_cases h : (t : ℝ) = 1
  · rw [h]; simpa using hw
  · have : 0 < 1 - (t : ℝ) := by
      have := lt_of_le_of_ne t.property.2 h
      linarith
    positivity

/-- The open openStar of `a` contracts onto the vertex at `a`, keeping it fixed. -/
def openStarContraction (a : α) (p : Realization α) (hp : p.val a = 1) (hpa : p ∈ openStar a) :
    WedgeAt.PointedContraction (⟨p, hpa⟩ : openStar a) where
  map := ⟨fun z ↦ ⟨segment p z.2.val a hp z.2.property z.1,
      segment_mem_openStar p z.2.val a hp z.2.property z.1⟩, by
    refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun b ↦ ?_) _) _
    have h2 : Continuous fun z : I × openStar a ↦ z.2.val :=
      continuous_subtypeVal.comp continuous_snd
    have : Continuous fun z : I × openStar a ↦ z.2.val.val b :=
      (continuous_weight b).comp h2
    fun_prop⟩
  start z := by
    apply Subtype.ext; apply Subtype.ext; funext b
    change (0 : ℝ) * _ + (1 - 0) * p.val b = p.val b
    ring
  finish z := by
    apply Subtype.ext; apply Subtype.ext; funext b
    change (1 : ℝ) * z.val.val b + (1 - 1) * p.val b = z.val.val b
    ring
  fixed t := by
    apply Subtype.ext; apply Subtype.ext; funext b
    change (t : ℝ) * p.val b + (1 - t) * p.val b = p.val b
    ring

end McCord.Realization

namespace CWSuspension

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

omit [CompactSpace X] [T2Space X] in
theorem bottom_mem_away (x : X) : q (x, 0) ∈ away (X := X) 1 := by
  change ht (q (x, 0)) ≠ 1
  rw [ht_q]
  exact zero_ne_one

omit [CompactSpace X] [T2Space X] in
theorem mul_ht_ne_one (s : I) {z : CWSuspension X} (hz : z ∈ away (X := X) 1) :
    s * ht z ≠ 1 := fun he ↦
  hz (le_antisymm (ht z).property.2 (he ▸ unitInterval.mul_le_right))

/-- The lower open cone contracts onto the bottom cone point, keeping it fixed. -/
def coneContraction (x : X) :
    WedgeAt.PointedContraction (⟨q (x, 0), bottom_mem_away x⟩ : away (X := X) 1) where
  map := ⟨fun p ↦ ⟨q (base p.2.val, p.1 * ht p.2.val), by
      change ht (q _) ≠ 1
      rw [ht_q]
      exact mul_ht_ne_one p.1 p.2.property⟩, by
    apply (quotient.restrictPreimage_isOpen (open_away 1)).continuous_lift_prod_right
    apply Continuous.subtype_mk
    have he : (fun p : I × (q ⁻¹' away (X := X) 1) ↦
        q (base (q p.2.val), p.1 * ht (q p.2.val))) =
        fun p ↦ q (p.2.val.1, p.1 * p.2.val.2) := by
      funext p
      obtain ⟨s, ⟨⟨y, t⟩, ht'⟩⟩ := p
      change q (base (q (y, t)), s * t) = q (y, s * t)
      by_cases h : t = 0
      · rw [h, mul_zero]; exact bottom _ _
      · have h1 : t ≠ 1 := fun h1 ↦ ht' (by rw [ht_q, h1])
        rw [base_q h h1]
    change Continuous (fun p : I × (q ⁻¹' away (X := X) 1) ↦
      q (base (q p.2.val), p.1 * ht (q p.2.val)))
    rw [he]
    fun_prop⟩
  start z := by
    apply Subtype.ext
    change q (base z.val, 0 * ht z.val) = q (x, 0)
    rw [zero_mul]; exact bottom _ _
  finish z := by
    apply Subtype.ext
    change q (base z.val, 1 * ht z.val) = z.val
    rw [one_mul, base_spec]
  fixed t := by
    apply Subtype.ext
    change q (base (q (x, 0)), t * ht (q (x, 0))) = q (x, 0)
    rw [ht_q, mul_zero]; exact bottom _ _

end CWSuspension

/-! ### The wedge `(K ∨ K) ∨ ΣRP²` -/

namespace IcosahedralSpheres.Vertex

variable (α : Type) [PartialOrder α] [Fintype α] [Nonempty (McCord.Realization α)]

/-- The chosen vertex has weight one at the chosen element. -/
theorem vertex_val_elt : (vertex α).val (elt α) = 1 := by
  classical
  have h : vertex α ∈ (McCord.Realization.cellMap (cell α)).target :=
    (McCord.Realization.cellMap _).map_source (Metric.mem_ball_self one_pos)
  have hz (b : α) (hb : b ≠ elt α) : (vertex α).val b = 0 := by
    refine le_antisymm (not_lt.mp fun hpos ↦ hb ?_) ((vertex α).property.1 b)
    have hm := (h b).mp hpos
    change b ∈ ({elt α} : Finset _) at hm
    exact Finset.mem_singleton.mp hm
  have hsum := (vertex α).property.2.1
  rwa [Finset.sum_eq_single (elt α) (fun b _ hb ↦ hz b hb)
    (fun h ↦ (h (Finset.mem_univ _)).elim)] at hsum

/-- The chosen vertex lies in the open star of the chosen element. -/
theorem vertex_mem_openStar : vertex α ∈ McCord.Realization.openStar (elt α) := by
  change 0 < (vertex α).val (elt α)
  rw [vertex_val_elt]
  exact one_pos

/-- The open star of the chosen vertex contracts onto it. -/
def contraction : WedgeAt.PointedContraction
    (⟨vertex α, vertex_mem_openStar α⟩ : McCord.Realization.openStar (elt α)) :=
  McCord.Realization.openStarContraction (elt α) (vertex α) (vertex_val_elt α)
    (vertex_mem_openStar α)

end IcosahedralSpheres.Vertex

/-- The chart of the circle at a point. -/
abbrev circleChart (p : Circle) := chartAt (EuclideanSpace ℝ (Fin 1)) p

/-- The domain of the chart at a point of the circle, the complement of the opposite point,
contracts onto that point. -/
def circleContraction (p : Circle) :
    WedgeAt.PointedContraction (⟨p, mem_chart_source _ p⟩ : (circleChart p).source) :=
  haveI := finrank_real_complex_fact'
  WedgeAt.chartContraction _ ((circleChart p).toHomeomorphSourceTarget.trans
    ((Homeomorph.setCongr (show (circleChart p).target = univ from stereographic'_target _)).trans
      (Homeomorph.Set.univ _)))

namespace SuspendedWedge

open IcosahedralWitnesses IcosahedralSpheres SuspensionSpheres

attribute [local instance] WedgeTwoIcosahedral.cw WedgeTwoIcosahedral.compact
  RealProjectivePlane.compactSpace RealProjectivePlane.t2Space SuspendedPlane.cwComplexSpace
  SuspendedPlane.simply SuspendedPlane.trivialFirst SuspendedPlane.rational

local instance : T2Space WedgeTwoIcosahedral.Space := WedgeTwoIcosahedral.cw.t2
local instance : T2Space SuspendedPlane := SuspendedPlane.cwComplexSpace.t2
local instance : PathConnectedSpace WedgeTwoIcosahedral.Space :=
  WedgeTwoIcosahedral.acyclic.pathConnected
local instance : RationallyAcyclicSpace WedgeTwoIcosahedral.Space :=
  acyclic_rationallyAcyclic (h := WedgeTwoIcosahedral.acyclic)
local instance : TrivialFirstHomologySpace WedgeTwoIcosahedral.Space :=
  acyclic_trivialFirstHomology (h := WedgeTwoIcosahedral.acyclic)
local instance : Nontrivial SuspendedPlane := by
  let a := Classical.arbitrary RealProjectivePlane
  exact ⟨CWSuspension.q (a, 0), CWSuspension.q (a, 1), fun h ↦ (show (0 : I) ≠ 1 from zero_ne_one)
    (congrArg (CWSuspension.ht (X := RealProjectivePlane)) h)⟩

/-- The element of the poset at whose vertex `K ∨ K` is joined. -/
abbrev elt : WedgeTwoIcosahedral.WedgePoset :=
  @Vertex.elt _ (specializationOrder _) (Fintype.ofFinite _) _

/-- The vertex of `K ∨ K` at which the wedge is formed, a `0`-cell of its triangulation. -/
abbrev vertex : WedgeTwoIcosahedral.Space :=
  @Vertex.vertex _ (specializationOrder _) (Fintype.ofFinite _) _

/-- The bottom cone point of the suspended projective plane. -/
abbrev pole : SuspendedPlane := CWSuspension.q (Classical.arbitrary RealProjectivePlane, 0)

/-- The wedge `(K ∨ K) ∨ ΣRP²`. -/
abbrev Space := WedgeAt WedgeTwoIcosahedral.Space SuspendedPlane vertex pole

theorem vertex_val : vertex.val elt = 1 := by
  let : PartialOrder WedgeTwoIcosahedral.WedgePoset := specializationOrder _
  let : Fintype WedgeTwoIcosahedral.WedgePoset := Fintype.ofFinite _
  classical
  have h : (Vertex.vertex WedgeTwoIcosahedral.WedgePoset) ∈
      (McCord.Realization.cellMap (Vertex.cell WedgeTwoIcosahedral.WedgePoset)).target :=
    (McCord.Realization.cellMap _).map_source (Metric.mem_ball_self one_pos)
  have hz (b : WedgeTwoIcosahedral.WedgePoset) (hb : b ≠ elt) : vertex.val b = 0 := by
    refine le_antisymm (not_lt.mp fun hpos ↦ hb ?_) (vertex.property.1 b)
    have hm := (h b).mp hpos
    change b ∈ ({Vertex.elt _} : Finset _) at hm
    exact Finset.mem_singleton.mp hm
  have hsum := vertex.property.2.1
  rwa [Finset.sum_eq_single elt (fun b _ hb ↦ hz b hb) (fun h ↦ (h (Finset.mem_univ _)).elim)]
    at hsum

theorem vertex_mem_openStar : vertex ∈ @McCord.Realization.openStar _ (specializationOrder _)
    (Fintype.ofFinite _) elt := by
  change 0 < vertex.val elt
  rw [vertex_val]; exact one_pos

/-- The wedge is a CW-complex: both basepoints are `0`-cells. -/
theorem cw : CWComplexSpace Space := by
  obtain ⟨c⟩ := realProjectivePlane_cwComplexSpace.cw
  let := c
  exact WedgeAt.cwComplexSpace_of_zeroCells
    (@McCord.Realization.cwComplex WedgeTwoIcosahedral.WedgePoset (specializationOrder _)
      (Fintype.ofFinite _))
    (CWSuspension.cells (X := RealProjectivePlane))
    (@Vertex.cell WedgeTwoIcosahedral.WedgePoset (specializationOrder _) (Fintype.ofFinite _) _)
    ⟨false⟩

/-- Both summands are compact. -/
theorem compact : CompactSpace Space := WedgeAt.compactSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Both summands are path-connected. -/
theorem pathConnected : PathConnectedSpace Space := WedgeAt.pathConnectedSpace_of_summands

attribute [local instance] cw compact pathConnected

local instance : T2Space Space := cw.t2

/-- The inclusion of `K ∨ K`. -/
def inclLeft : C(WedgeTwoIcosahedral.Space, Space) := ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩

/-- The retraction onto `K ∨ K`. -/
def retrLeft : C(Space, WedgeTwoIcosahedral.Space) :=
  ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩

/-- The inclusion of `ΣRP²`. -/
def inclRight : C(SuspendedPlane, Space) := ⟨WedgeAt.inr, WedgeAt.continuous_inr⟩

/-- The retraction onto `ΣRP²`. -/
def retrRight : C(Space, SuspendedPlane) :=
  ⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩

theorem retrLeft_inclLeft : LeftInverse retrLeft inclLeft := WedgeAt.retractLeft_inl

theorem retrRight_inclRight : LeftInverse retrRight inclRight := WedgeAt.retractRight_inr

/-- The wedge has two distinct points. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne SuspendedPlane
  exact ⟨⟨inclRight a, inclRight b, fun h ↦ hab (by
    simpa only [retrRight_inclRight a, retrRight_inclRight b] using congrArg retrRight h)⟩⟩

/-- `K ∨ K` is a retract, with nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space := fun h ↦
  Wedge.not_abelian (abelianFundamentalGroupSpace_of_retract inclLeft retrLeft retrLeft_inclLeft
    (h := h))

/-- `K ∨ K` is a retract, with infinite fundamental group. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space := fun h ↦
  WedgeTwoIcosahedral.not_finiteFundamentalGroup
    (finiteFundamentalGroupSpace_of_retract inclLeft retrLeft retrLeft_inclLeft h)

/-- `K ∨ K` is a retract, and its fundamental group has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Space := fun h ↦
  Wedge.not_torsionFree
    (torsionFreeFundamentalGroupSpace_of_retract inclLeft retrLeft retrLeft_inclLeft (hY := h))

/-- `ΣRP²` is a retract, and its homology has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace Space := fun h ↦
  SuspendedPlane.torsion (torsionFreeHomology_of_retract inclRight retrRight retrRight_inclRight h)

/-- Mayer–Vietoris for the open openStar of the vertex and the lower cone of the suspension. -/
theorem rational : RationallyAcyclicSpace Space :=
  WedgeAt.rationallyAcyclicSpace_of_contractions inferInstance SuspendedPlane.rational
    (@McCord.Realization.isOpen_openStar _ (specializationOrder _) (Fintype.ofFinite _) elt)
    (CWSuspension.open_away 1) vertex_mem_openStar (CWSuspension.bottom_mem_away _)
    (@McCord.Realization.openStarContraction _ (specializationOrder _) (Fintype.ofFinite _) elt
      vertex vertex_val vertex_mem_openStar)
    (CWSuspension.coneContraction (Classical.arbitrary RealProjectivePlane))

/-- Mayer–Vietoris for the open openStar of the vertex and the lower cone of the suspension. -/
theorem first : TrivialFirstHomologySpace Space :=
  WedgeAt.trivialFirstHomologySpace_of_contractions inferInstance SuspendedPlane.trivialFirst
    (@McCord.Realization.isOpen_openStar _ (specializationOrder _) (Fintype.ofFinite _) elt)
    (CWSuspension.open_away 1) vertex_mem_openStar (CWSuspension.bottom_mem_away _)
    (@McCord.Realization.openStarContraction _ (specializationOrder _) (Fintype.ofFinite _) elt
      vertex vertex_val vertex_mem_openStar)
    (CWSuspension.coneContraction (Classical.arbitrary RealProjectivePlane))

/-- A rationally acyclic space has Euler characteristic one. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace Space :=
  have := rational
  rationallyAcyclic_not_eulerCharacteristicZero

/-- A rationally acyclic compact CW-complex has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty Space :=
  have := rational
  cw_compact_rationallyAcyclic_fixedPointProperty

/-- An arc attached at the joining point gives a CW-complex. -/
theorem stick_cw : CWComplexSpace (CWStick Space (WedgeAt.inl vertex)) := by
  obtain ⟨c⟩ := realProjectivePlane_cwComplexSpace.cw
  let := c
  exact WedgeAt.cwStick_inl_cwComplexSpace
    (@McCord.Realization.cwComplex WedgeTwoIcosahedral.WedgePoset (specializationOrder _)
      (Fintype.ofFinite _))
    (CWSuspension.cells (X := RealProjectivePlane))
    (@Vertex.cell WedgeTwoIcosahedral.WedgePoset (specializationOrder _) (Fintype.ofFinite _) _)
    ⟨false⟩

/-- The homeomorphisms fixing the joining point have finitely many orbits: wedge those of
`K ∨ K` fixing the vertex with those of `ΣRP²` fixing the cone point. -/
theorem stab : FiniteStabilizerOrbits (WedgeAt.inl vertex : Space) := by
  have := realProjectivePlane_cwComplexSpace
  have := realProjectivePlane_homogeneous
  have := RealProjectivePlane.nontrivial
  have := realProjectivePlane_rationallyAcyclic.pathConnected
  exact WedgeAt.finiteStabilizerOrbits_inl
    (@McCord.Realization.finiteStabilizerOrbits_of_card_support _ (specializationOrder _)
      (Fintype.ofFinite _) vertex
      (@Vertex.vertex_card _ (specializationOrder _) (Fintype.ofFinite _) _))
    (suspension_finiteStabilizerOrbits pole)

/-- Finitely many stabilizer orbits give finitely many orbits. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := stab.finitelyManyOrbits

end SuspendedWedge

end TopologyByExample
