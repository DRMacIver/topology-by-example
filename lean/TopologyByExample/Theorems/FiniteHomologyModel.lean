/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairLoops
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.TinyBundle020
public import Mathlib.Geometry.Convex.ConvexSpace.CompactSpaceStdSimplex
import Mathlib.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex

/-!
# A finite quotient for a family of singular simplices

Take finitely many singular simplices of one dimension. Glue faces carrying
the same map to the target, allowing any permutation of their coordinates.
Two points are identified exactly when some permutation taking one to the
other matches the maps on the smallest faces containing the points.

Near a fibre of the quotient map we separate the finitely many possible
barycentric coordinate values by disjoint open sets. Each nearby point can
be moved linearly towards the corresponding point of the fibre. These
motions respect the identifications and give a local contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Convexity Filter
open scoped unitInterval

namespace TopologyByExample.FiniteHomology

universe u

/-- The simplex with `m` vertices. -/
abbrev Simplex (m : ℕ) := StdSimplex ℝ (Fin m)

variable {m : ℕ} {J X : Type u} [TopologicalSpace X]

/-- The face spanned by the nonzero coordinates of a point. -/
def InFace (z x : Simplex m) : Prop := ∀ i, x.weights i = 0 → z.weights i = 0

private theorem perm_coord (e : Equiv.Perm (Fin m)) (x : Simplex m) (i : Fin m) :
    (x.map e).weights (e i) = x.weights i := by
  rw [StdSimplex.weights_map, Finsupp.mapDomain_apply_of_injective e.injective]

private theorem InFace.perm {z x : Simplex m} (h : InFace z x) (e : Equiv.Perm (Fin m)) :
    InFace (z.map e) (x.map e) := by
  intro i
  obtain ⟨j, rfl⟩ := e.surjective i
  rw [perm_coord, perm_coord]
  exact h j

variable (F : J → C(Simplex m, X))

/-- Glue points by permutations identifying their supporting faces as singular simplices. -/
def glue : Setoid (J × Simplex m) where
  r a b := ∃ e : Equiv.Perm (Fin m), a.2.map e = b.2 ∧
    ∀ z, InFace z a.2 → F a.1 z = F b.1 (z.map e)
  iseqv :=
    { refl := fun a ↦ ⟨Equiv.refl _, StdSimplex.map_id _, fun z _ ↦
        congrArg (F a.1) (StdSimplex.map_id z).symm⟩
      symm := by
        rintro a b ⟨e, he, h⟩
        have hi (x : Simplex m) : (x.map e.symm).map e = x := by
          rw [← StdSimplex.map_comp, Equiv.self_comp_symm, StdSimplex.map_id]
        have hr : b.2.map e.symm = a.2 := by
          rw [← he, ← StdSimplex.map_comp, Equiv.symm_comp_self, StdSimplex.map_id]
        refine ⟨e.symm, hr, fun z hz ↦ ?_⟩
        rw [h _ (hr ▸ hz.perm e.symm), hi]
      trans := by
        rintro a b c ⟨e, he, h⟩ ⟨d, hd, k⟩
        refine ⟨e.trans d, ?_, fun z hz ↦ ?_⟩
        · exact (StdSimplex.map_comp a.2 e d).trans (by rw [he, hd])
        · exact (h z hz).trans ((k _ (he ▸ hz.perm e)).trans
            (congrArg (F c.1) (StdSimplex.map_comp z e d).symm)) }

variable [TopologicalSpace J] [DiscreteTopology J]

private theorem glue_closed :
    IsClosed {p : (J × Simplex m) × (J × Simplex m) | glue F p.1 p.2} := by
  have : T2Space (Simplex m) := (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin m)).t2Space
  change IsClosed {p : (J × Simplex m) × (J × Simplex m) |
    ∃ e : Equiv.Perm (Fin m), p.1.2.map e = p.2.2 ∧
      ∀ z, InFace z p.1.2 → F p.1.1 z = F p.2.1 (z.map e)}
  simp only [ofPred_exists, ofPred_and, ofPred_forall]
  apply isClosed_iUnion_of_finite
  intro e
  refine (isClosed_eq ((StdSimplex.continuous_map ℝ e).comp (continuous_snd.comp continuous_fst))
    (continuous_snd.comp continuous_snd)).inter ?_
  apply isClosed_iInter
  intro z
  have ho : IsOpen {x : Simplex m | InFace z x} := by
    simp only [InFace, ofPred_forall]
    refine isOpen_iInter_of_finite fun i ↦ ?_
    by_cases hi : z.weights i = 0
    · simp [hi]
    · simp only [hi, imp_false]
      exact isOpen_ne_fun (StdSimplex.continuous_weights_apply ℝ i) continuous_const
  let D := {p : J × J | F p.1 z = F p.2 (z.map e)}
  have hd := (isClosed_discrete D).preimage
    (((continuous_fst.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd)) :
      Continuous (fun p : (J × Simplex m) × (J × Simplex m) ↦ (p.1.1, p.2.1)))
  convert (ho.preimage (continuous_snd.comp continuous_fst)).isClosed_compl.union hd using 1
  ext p
  exact imp_iff_not_or

variable [Finite J]

private theorem hausdorff : T2Space (Quotient (glue F)) := by
  have : T2Space (Simplex m) := (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin m)).t2Space
  let q := Quotient.mk (glue F)
  have hq : IsClosedMap q := by
    intro C hC
    apply isQuotientMap_quotient_mk'.isClosed_preimage.mp
    have hc := (((hC.preimage continuous_fst).inter
      (glue_closed F)).isCompact.image continuous_snd).isClosed
    convert hc using 1
    ext x
    constructor
    · rintro ⟨y, hy, he⟩
      exact ⟨(y, x), ⟨hy, Quotient.exact he⟩, rfl⟩
    · rintro ⟨⟨y, z⟩, ⟨hy, he⟩, rfl⟩
      exact ⟨y, hy, Quotient.sound he⟩
  have hs : Surjective q := Quotient.mk_surjective
  have : NormalSpace (Quotient (glue F)) :=
    normalSpace_of_closed_continuous_surjective continuous_quotient_mk' hq hs
  have : T1Space (Quotient (glue F)) := by
    refine ⟨fun a ↦ ?_⟩
    obtain ⟨y, rfl⟩ := hs a
    simpa only [image_singleton] using hq {y} isClosed_singleton
  infer_instance

private theorem simplex_lpc : LocallyPathConnectedSpace (Simplex m) := by
  let p : Simplex m → Fin m → ℝ := fun x ↦ x.weights
  have h : IsEmbedding p := StdSimplex.isEmbedding_toFun_comp_weights ℝ _
  have hc : Convex ℝ (range p) := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ a b ha hb hab
    refine ⟨convexCombPair a b ha hb hab x y, ?_⟩
    funext i
    simp [p, StdSimplex.weights_convexCombPair]
  have : LocallyPathConnectedSpace (range p) := hc.locallyPathConnectedSpace
  exact h.toHomeomorph.symm.isQuotientMap.locallyPathConnectedSpace

/-- The space obtained by gluing the matching faces. -/
abbrev Q := Quotient (glue F)

/-- The quotient map from the disjoint union of simplices. -/
abbrev q := Quotient.mk (glue F)

private def box (U : ℝ → Set ℝ) (a : Simplex m) : Set (Simplex m) :=
  {x | ∀ i, x.weights i ∈ U (a.weights i)}

private theorem open_box {U : ℝ → Set ℝ} (ho : ∀ x, IsOpen (U x)) (a : Simplex m) :
    IsOpen (box U a) := by
  simp only [box, ofPred_forall]
  exact isOpen_iInter_of_finite fun i ↦
    (ho _).preimage (StdSimplex.continuous_weights_apply ℝ i)

/-- On the inverse image of a closed neighbourhood, round each coordinate to a
coordinate of the central fibre. The rounding respects permutations and faces. -/
private theorem rounding [T2Space (Q F)] (y : Q F) :
    ∃ W ∈ 𝓝 y, IsClosed W ∧ ∃ r : C((q F ⁻¹' W), Simplex m),
      (∀ a, q F (a.val.1, r a) = y) ∧ (∀ a, InFace (r a) a.val.2) ∧
      ∀ (a b : ↥(q F ⁻¹' W)) (e : Equiv.Perm (Fin m)),
        a.val.2.map e = b.val.2 → (r a).map e = r b := by
  obtain ⟨p, rfl⟩ := (show Surjective (q F) from Quotient.mk_surjective) y
  let D := insert (0 : ℝ) (range p.2.weights)
  have hd : D.Finite := (finite_range _).insert _
  obtain ⟨U, hu, hsep⟩ := hd.t2_separation
  have he {r s x : ℝ} (hr : r ∈ D) (hs : s ∈ D) (hx : x ∈ U r) (hy : x ∈ U s) : r = s :=
    by_contra fun h ↦ disjoint_left.mp (hsep hr hs h) hx hy
  let V := {b : J × Simplex m | ∃ z, q F (b.1, z) = q F p ∧ b.2 ∈ box U z}
  have ho : IsOpen V := by
    simp only [V, ofPred_exists, ofPred_and]
    refine isOpen_iUnion fun z ↦ ?_
    exact ((isOpen_discrete {j | q F (j, z) = q F p}).preimage continuous_fst).inter
      ((open_box (fun x ↦ (hu x).2) z).preimage continuous_snd)
  have hq : Continuous (q F) := continuous_quotient_mk'
  have hn : (q F '' Vᶜ)ᶜ ∈ 𝓝 (q F p) := by
    apply (hq.isClosedMap _ ho.isClosed_compl).isOpen_compl.mem_nhds
    rintro ⟨b, hb, heq⟩
    exact hb ⟨b.2, heq, fun i ↦ (hu _).1⟩
  obtain ⟨W, hw, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset hn
  have hv (a : ↥(q F ⁻¹' W)) : a.val ∈ V := by
    by_contra hn
    exact hsub a.property ⟨a.val, hn, rfl⟩
  choose r hr hb using (show ∀ a : ↥(q F ⁻¹' W),
    ∃ z, q F (a.val.1, z) = q F p ∧ a.val.2 ∈ box U z from hv)
  have hD (a : ↥(q F ⁻¹' W)) (i : Fin m) : (r a).weights i ∈ D := by
    obtain ⟨e, he, _⟩ := Quotient.exact (hr a)
    change (r a).map e = p.2 at he
    exact Or.inr ⟨e i, by rw [← he, perm_coord]⟩
  have hcont : Continuous r := by
    rw [continuous_iff_continuousAt]
    intro a
    refine (continuousAt_const (y := r a)).congr_of_eventuallyEq ?_
    have hn := ((open_box (fun x ↦ (hu x).2) (r a)).preimage
      (continuous_snd.comp continuous_subtypeVal)).mem_nhds (hb a)
    filter_upwards [hn] with b hh
    exact StdSimplex.ext (Finsupp.ext fun i ↦ he (hD b i) (hD a i) (hb b i) (hh i))
  refine ⟨W, hw, hcl, ⟨r, hcont⟩, hr, ?_, ?_⟩
  · intro a i hi
    exact he (hD a i) (mem_insert _ _) (hb a i) (hi.symm ▸ (hu 0).1)
  · intro a b e hab
    change (r a).map e = r b
    apply StdSimplex.ext
    apply Finsupp.ext
    intro i
    obtain ⟨j, rfl⟩ := e.surjective i
    rw [perm_coord]
    apply he (hD a j) (hD b (e j)) (hb a j)
    have h := hb b (e j)
    rwa [← hab, perm_coord] at h

private def slide (t : I) (x y : Simplex m) : Simplex m :=
  convexCombPair (R := ℝ) (σ t) t (unitInterval.nonneg _) (unitInterval.nonneg _) (by simp) x y

private theorem slide_continuous {Y : Type*} [TopologicalSpace Y]
    {t : Y → I} {a b : Y → Simplex m} (ht : Continuous t) (ha : Continuous a)
    (hb : Continuous b) : Continuous (fun p ↦ slide (t p) (a p) (b p)) := by
  rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous_iff]
  refine continuous_pi fun i ↦ ?_
  simp only [comp_apply, slide, unitInterval.coe_symm_eq, StdSimplex.weights_convexCombPair,
    Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  have h := StdSimplex.continuous_weights_apply (R := ℝ) i
  exact ((continuous_const.sub (continuous_subtypeVal.comp ht)).mul (h.comp ha)).add
    ((continuous_subtypeVal.comp ht).mul (h.comp hb))

private theorem semiContractible [T2Space (Q F)] : LocalHomotopy.SemiContractible (Q F) := by
  intro y
  obtain ⟨W, hw, hcl, r, hr, hface, heq⟩ := rounding F y
  have hq : Continuous (q F) := continuous_quotient_mk'
  let T := q F ⁻¹' W
  have : CompactSpace T := isCompact_iff_compactSpace.mp (hcl.preimage hq).isCompact
  let π : C(I × T, I × W) :=
    ⟨fun p ↦ (p.1, ⟨q F p.2.val, p.2.property⟩),
      continuous_fst.prodMk ((hq.comp (continuous_subtypeVal.comp continuous_snd)).subtype_mk _)⟩
  have hs : Surjective π := by
    rintro ⟨t, w, hw⟩
    obtain ⟨a, rfl⟩ := (show Surjective (q F) from Quotient.mk_surjective) w
    exact ⟨(t, ⟨a, hw⟩), rfl⟩
  have hp : IsQuotientMap π := .of_surjective_continuous hs π.continuous
  let G : C(I × T, Q F) :=
    ⟨fun p ↦ q F (p.2.val.1, slide p.1 p.2.val.2 (r p.2)),
      hq.comp ((continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)).prodMk
        (slide_continuous continuous_fst (continuous_snd.comp
          (continuous_subtypeVal.comp continuous_snd)) (r.continuous.comp continuous_snd)))⟩
  have hg : FactorsThrough G π := by
    rintro ⟨t, a⟩ ⟨s, b⟩ h
    obtain ⟨rfl, h'⟩ := Prod.mk.inj h
    have hab : q F a.val = q F b.val := congrArg Subtype.val h'
    obtain ⟨e, he, hm⟩ := Quotient.exact hab
    apply Quotient.sound
    refine ⟨e, ?_, fun z hz ↦ hm z ?_⟩
    · change (slide t a.val.2 (r a)).map e = slide t b.val.2 (r b)
      unfold slide
      rw [(StdSimplex.isAffineMap_map ℝ e).map_convexCombPair, he, heq a b e he]
    · intro i hi
      apply hz i
      change (slide t a.val.2 (r a)).weights i = 0
      simp [slide, hi, hface a i hi]
  let H := hp.lift G hg
  have hH (t : I) (a : T) : H (π (t, a)) = G (t, a) :=
    DFunLike.congr_fun (hp.lift_comp _ hg) (t, a)
  refine ⟨W, hw, y, ⟨⟨H, ?_, ?_⟩⟩⟩
  · rintro ⟨w, hw⟩
    obtain ⟨a, rfl⟩ := (show Surjective (q F) from Quotient.mk_surjective) w
    exact (hH 0 ⟨a, hw⟩).trans (by simp [G, slide])
  · rintro ⟨w, hw⟩
    obtain ⟨a, rfl⟩ := (show Surjective (q F) from Quotient.mk_surjective) w
    exact (hH 1 ⟨a, hw⟩).trans (by simpa [G, slide] using hr ⟨a, hw⟩)

/-- The quotient is compact metrizable, locally path connected and semilocally simply
connected. The singular simplices descend to a single map to the original target. -/
theorem model :
    CompactSpace (Q F) ∧ T2Space (Q F) ∧ SecondCountableTopology (Q F) ∧
      LocallyPathConnectedSpace (Q F) ∧ LocalHomotopy.SemiSimple (Q F) ∧
      ∃ f : C(Q F, X), ∀ a, f (q F a) = F a.1 a.2 := by
  have := hausdorff F
  have : LocallyPathConnectedSpace (Simplex m) := simplex_lpc
  have : SecondCountableTopology (Simplex m) :=
    (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin m)).secondCountableTopology
  have hq : IsQuotientMap (q F) := isQuotientMap_quotient_mk'
  refine ⟨hq.surjective.compactSpace hq.continuous, inferInstance,
    secondCountable_of_compact_surjection hq.continuous hq.surjective,
    hq.locallyPathConnectedSpace, LocalHomotopy.semiSimple_of_semiContractible
      (semiContractible F), ?_⟩
  let f : C(J × Simplex m, X) :=
    ⟨fun a ↦ F a.1 a.2, continuous_prod_of_discrete_left.mpr fun j ↦ (F j).continuous⟩
  have hf : ∀ a b, glue F a b → f a = f b := by
    rintro a b ⟨e, he, h⟩
    exact (h a.2 (fun _ hi ↦ hi)).trans (congrArg (F b.1) he)
  exact ⟨⟨Quotient.lift f hf, Continuous.quotient_lift f.continuous _⟩, fun _ ↦ rfl⟩

end TopologyByExample.FiniteHomology
