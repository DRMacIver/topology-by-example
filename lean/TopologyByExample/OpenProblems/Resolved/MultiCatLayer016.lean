/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman,
  Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.LocallyConstant.Basic
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedABC
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedDEF
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedGHI
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedJKLM
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedRS
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer013
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer014
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer014
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer015
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpPart02
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part02
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Spaces.TinyBundle011
import TopologyByExample.Spaces.TopologistsSineCurveChain
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Consolidated.PseudoArcExtension
public import TopologyByExample.Theorems.Consolidated.Sweep29
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.TinyBundle035
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Theorems.PolishSpacesOperators
import all TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import TopologyByExample.Theorems.SparseTwin075
import TopologyByExample.Theorems.TriageBatch7Theorems
import TopologyByExample.Theorems.UniqueSequentialPaths

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer016`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AbelianPotentialDensity.lean
section _Consolidated_001

/-!
# Zariski density does not suffice for potential density

This formalizes the doubling obstruction of D. Dikranjan and D. Shakhmatov, *Hewitt–Marczewski–
Pondiczery type theorem for abelian groups and Markov's potential density*, Lemma 3.1 and
Example 3.3. It answers both parts of Question 45 in their chapter in *Open Problems in
Topology II*. A large Boolean factor ensures the cardinal bound for the original set.
Doubling kills this factor and leaves only countably many points of the set in a group
too large for those points to be dense.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function TopologyByExample.GroupTopologies
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.TopologicalGroups
open TopologyByExample.OpenProblems.Solutions.AbelianZariski
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity

private abbrev J := Set (Set ℤ)
private abbrev L := J → ℤ
private abbrev B := L → ZMod 2
private abbrev G := Multiplicative (B × L)
private def axis (k : ℤ) : G := Multiplicative.ofAdd (0, fun _ => k)
private def largeSet : Set G := {g | ∃ k : ℤ, g.toAdd.2 = fun _ => k}

private theorem axis_injective : Injective axis := fun _ _ h =>
  congrArg (fun g : G => g.toAdd.2 ∅) h

private theorem axis_subset : range axis ⊆ largeSet := by
  rintro _ ⟨k, rfl⟩
  exact ⟨k, rfl⟩

private theorem size_bound : #G ≤ (2 : Cardinal) ^ ((2 : Cardinal) ^ #largeSet) := by
  classical
  let encode (v : L) (w : L) : ZMod 2 := if v = w then 1 else 0
  have hein : Injective encode := by
    intro v w h
    by_contra hvw
    simpa [encode, Ne.symm hvw] using congrFun h v
  have hLB : #L ≤ #B := Cardinal.mk_le_of_injective hein
  have hBS : #B ≤ #largeSet := by
    let embed (b : B) : largeSet := ⟨Multiplicative.ofAdd (b, 0), 0, rfl⟩
    exact Cardinal.mk_le_of_injective (f := embed) fun _ _ h =>
      congrArg (fun g : largeSet => g.val.toAdd.1) h
  have hL : ℵ₀ ≤ #L := Cardinal.aleph0_le_mk _
  calc
    #G = #B * #L := by change #(B × L) = _; simp only [Cardinal.mk_prod, Cardinal.lift_eq_id,
        Cardinal.mk_pi, Cardinal.mk_fintype, ZMod.card, Nat.cast_ofNat, Cardinal.prod_const, id_eq,
        Cardinal.mk_eq_aleph0, Cardinal.mk_set, Cardinal.two_power_aleph0]
    _ = #B := by rw [Cardinal.mul_eq_max (hL.trans hLB) hL, max_eq_left hLB]
    _ ≤ #largeSet := hBS
    _ ≤ _ := ((Cardinal.cantor _).trans (Cardinal.cantor _)).le

private theorem largeSet_zariski {F : Set G} (hs : largeSet ⊆ F) (hF : IsAlgebraicSet F) :
    F = univ := by
  apply algebraic_eq_univ_of_finite_inter (infinite_range_of_injective axis_injective) _
    (axis_subset.trans hs) hF
  intro w
  obtain ⟨c, n, h⟩ := exists_const_mul_zpow w
  by_cases hn : n = 0
  · by_cases hc : c = 1
    · left
      exact eq_univ_of_forall fun x => by simpa only [elementarySet, h, hn, zpow_ofNat, pow_zero,
          mul_one, mem_ofPred_eq] using hc
    · right
      have hz : elementarySet w = ∅ := by ext x; simp only [elementarySet, h, hn, zpow_ofNat,
          pow_zero, mul_one, hc, ofPred_false, mem_empty_iff_false]
      simp only [hz, empty_subset, inf_of_le_right, finite_empty]
  · right
    apply Set.Subsingleton.finite
    rintro x ⟨⟨i, rfl⟩, hi⟩ y ⟨⟨j, rfl⟩, hj⟩
    have hi' : c * axis i ^ n = 1 := (h _).symm.trans hi
    have hj' : c * axis j ^ n = 1 := (h _).symm.trans hj
    have he := congrArg (fun g : G => g.toAdd.2 ∅) (mul_left_cancel (hi'.trans hj'.symm))
    change n • i = n • j at he
    exact congrArg axis (by simpa [zsmul_eq_mul, hn] using he)

/-- The points of a Hausdorff closure are distinguished by traces of neighborhoods on
any family whose range they belong to the closure of. -/
private theorem trace_injective {X I : Type} [TopologicalSpace X] [T2Space X] (f : I → X) :
    InjOn (fun x : X => {s : Set I | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ f ⁻¹' U = s})
      (closure (range f)) := by
  intro x _ y hy h
  by_contra hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation hxy
  have ht : f ⁻¹' U ∈ {s : Set I | ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ f ⁻¹' W = s} :=
    (Set.ext_iff.mp h (f ⁻¹' U)).mp ⟨U, hU, hxU, rfl⟩
  obtain ⟨W, hW, hyW, hpre⟩ := ht
  obtain ⟨_, ⟨hw, hv⟩, i, rfl⟩ := mem_closure_iff.mp hy (W ∩ V) (hW.inter hV) ⟨hyW, hyV⟩
  exact Set.disjoint_left.mp hd (show i ∈ f ⁻¹' U from hpre ▸ hw) hv

private theorem not_dense (t : TopologicalSpace G) (hG : @IsTopologicalGroup G t _)
    (hT : @T2Space G t) (hd : @Dense G t largeSet) : False := by
  let := t
  let := hG
  let := hT
  classical
  let double (g : G) := g * g
  have hc : Continuous double := continuous_id.mul continuous_id
  have hsub : double '' largeSet ⊆ range axis := by
    rintro _ ⟨g, ⟨k, hk⟩, rfl⟩
    refine ⟨k + k, ?_⟩
    change ((0 : B), fun _ : J => k + k) = g.toAdd + g.toAdd
    apply Prod.ext
    · funext i
      change 0 = g.toAdd.1 i + g.toAdd.1 i
      rw [← two_mul, show (2 : ZMod 2) = 0 by decide, zero_mul]
    · funext i
      change k + k = g.toAdd.2 i + g.toAdd.2 i
      rw [hk]
  have hcl (g : G) : double g ∈ closure (range axis) :=
    closure_mono hsub (image_closure_subset_closure_image hc ⟨g, hd g, rfl⟩)
  let code (s : Set J) : G := Multiplicative.ofAdd (0, fun j => if j ∈ s then 1 else 0)
  have hcode : Injective (double ∘ code) := by
    intro s t he
    ext j
    have he' := congrArg (fun g : G => g.toAdd.2 j) he
    change (if j ∈ s then (1 : ℤ) else 0) + (if j ∈ s then 1 else 0) =
      (if j ∈ t then 1 else 0) + (if j ∈ t then 1 else 0) at he'
    by_cases hs : j ∈ s <;> by_cases ht : j ∈ t <;> simp_all
  apply cantor_injective fun s : Set J =>
    {a : Set ℤ | ∃ U : Set G, IsOpen U ∧ double (code s) ∈ U ∧ axis ⁻¹' U = a}
  intro s t h
  exact hcode (trace_injective axis (hcl (code s)) (hcl (code t)) h)

/-- Question 45(i) (TBE-OP-1971) fails even when the Zariski-dense set contains an infinite
cyclic subgroup. -/
theorem not_potentially_dense :
    ¬ DikranjanShakhmatovPotentialDensityAbelian := by
  intro h
  obtain ⟨t, hG, hT, hd⟩ := h G largeSet
    ((infinite_range_of_injective axis_injective).mono axis_subset) size_bound
    (fun _ hF hs => largeSet_zariski hs hF)
  exact @not_dense t hG hT hd

/-- Question 45(ii) (TBE-OP-3312) also has a negative answer for the same group and subset. -/
theorem not_potentially_dense_precompact :
    ¬ DikranjanShakhmatovPotentialDensityPrecompactAbelian := by
  classical
  intro h
  obtain ⟨t, hG, hT, hd⟩ := h G largeSet
    ((infinite_range_of_injective axis_injective).mono axis_subset) size_bound (by
      intro S hs x
      have hF : IsAlgebraicSet (⋃ w ∈ S, elementarySet w) := by
        refine ⟨{S}, ?_⟩
        change (⋃ w ∈ S, elementarySet w) = ⋂ s ∈ ({S} : Set _), ⋃ w ∈ s, elementarySet w
        simp only [mem_singleton_iff, iInter_iInter_eq_left]
      exact largeSet_zariski hs hF ▸ mem_univ x)
  exact @not_dense t hG.1 hT hd

end TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity

end

end _Consolidated_001

-- Source: ConvexThickening.lean
section _Consolidated_002

/-!
# Contractible, locally arc connected spaces with unique sequential limits

For a space X take the convex space of finitely supported monotone set functions f
with f(A) + f(Aᶜ) = 1. Give it the topology generated by f(U) > a for open U.
Point masses embed X. The subbasic conditions are convex, and interpolation to a
fixed function is continuous.

If every countable subspace of X is Hausdorff, this construction has unique
sequential limits. Indeed, we can separate the relevant parts of two putative
limits by sets that are disjoint on the union of all supports in sight.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.ConvexThickening

open FrontierMined

noncomputable section

private structure Thick (X : Type) where
  val : Set X → ℝ
  supp : ∃ S : Set X, S.Finite ∧ ∀ A B, S ∩ A ⊆ B → val A ≤ val B
  compl : ∀ A, val A + val Aᶜ = 1

variable {X : Type} [TopologicalSpace X]

private def subbase (X : Type) [TopologicalSpace X] : Set (Set (Thick X)) :=
  {W | ∃ U : Set X, IsOpen U ∧ ∃ a : ℝ, W = {f | a < f.val U}}

private instance : TopologicalSpace (Thick X) := generateFrom (subbase X)

private theorem open_gt {U : Set X} (hU : IsOpen U) (a : ℝ) :
    IsOpen {f : Thick X | a < f.val U} :=
  isOpen_generateFrom_of_mem ⟨U,hU,a,rfl⟩

private def point (x : X) : Thick X := by
  classical
  refine ⟨fun A ↦ if x ∈ A then 1 else 0, ⟨{x},finite_singleton x,?_⟩, ?_⟩
  · intro A B h
    by_cases hx : x ∈ A
    · simp only [hx, ↓reduceIte, h ⟨rfl, hx⟩, Std.le_refl]
    split_ifs <;> simp_all
  · intro A
    by_cases hx : x ∈ A <;> simp [hx]

omit [TopologicalSpace X] in
private theorem point_preimage (U : Set X) :
    point ⁻¹' {f : Thick X | 0 < f.val U} = U := by
  ext x
  by_cases hx : x ∈ U <;> simp [point,hx]

private theorem embedding : IsEmbedding (point : X → Thick X) := by
  have hc : Continuous (point : X → Thick X) := by
    apply continuous_generateFrom_iff.mpr
    rintro _ ⟨U,hU,a,rfl⟩
    by_cases h : a < 0
    · convert isOpen_univ (X := X) using 1
      ext x
      by_cases hx : x ∈ U <;> simp [point,hx,h,h.trans zero_lt_one]
    by_cases h' : a < 1
    · convert hU using 1
      ext x
      by_cases hx : x ∈ U <;> simp [point,hx,h,h']
    convert isOpen_empty (X := X) using 1
    ext x
    by_cases hx : x ∈ U <;> simp [point,hx,h,h']
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (map_le_iff_le_comap.mp (hc.tendsto x)) ?_, ?_⟩
  · intro s hs
    obtain ⟨U,hU,ho,hx⟩ := mem_nhds_iff.mp hs
    have h : point x ∈ {f : Thick X | 0 < f.val U} := by
      change x ∈ point ⁻¹' {f : Thick X | 0 < f.val U}
      rwa [point_preimage]
    exact mem_comap.mpr ⟨_, (open_gt ho 0).mem_nhds h,
      (point_preimage U).le.trans hU⟩
  · intro x y he
    have h := congrArg (fun f : Thick X ↦ f.val {x}) he
    by_contra hn
    simp only [point, mem_singleton_iff, ↓reduceIte, Ne.symm hn, one_ne_zero] at h

private def mix (f g : Thick X) (t : I) : Thick X where
  val A := (1 - t.val) * f.val A + t.val * g.val A
  supp := by
    obtain ⟨S,hs,h⟩ := f.supp
    obtain ⟨T,ht,k⟩ := g.supp
    refine ⟨S ∪ T,hs.union ht,fun A B hab ↦ add_le_add ?_ ?_⟩
    · exact mul_le_mul_of_nonneg_left (h A B ((inter_subset_inter_left _ subset_union_left
        |>.trans hab))) (sub_nonneg.mpr t.property.2)
    · exact mul_le_mul_of_nonneg_left (k A B ((inter_subset_inter_left _ subset_union_right
        |>.trans hab))) t.property.1
  compl A := by
    linear_combination (1 - t.val) * f.compl A + t.val * g.compl A

omit [TopologicalSpace X] in
private theorem ext {f g : Thick X} (h : ∀ A, f.val A = g.val A) : f = g := by
  cases f; cases g
  congr
  exact funext h

omit [TopologicalSpace X] in
private theorem mix_zero (f g : Thick X) : mix f g 0 = f := ext fun _ ↦ by simp only [mix,
    Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero]

omit [TopologicalSpace X] in
private theorem mix_one (f g : Thick X) : mix f g 1 = g := ext fun _ ↦ by simp only [mix,
    Icc.coe_one, sub_self, zero_mul, one_mul, zero_add]

private theorem continuous_mix (g : Thick X) :
    Continuous (fun p : I × Thick X ↦ mix p.2 g p.1) := by
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨U,hU,a,rfl⟩
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨t,f⟩ (h : a < (1 - t.val) * f.val U + t.val * g.val U)
  let b := f.val U - ((1 - t.val) * f.val U + t.val * g.val U - a) / 2
  have hb : b < f.val U := by dsimp only [b]; linarith
  let F (r : I) := (1 - r.val) * b + r.val * g.val U
  have hf : Continuous F := by unfold F; fun_prop
  have ht : a < F t := by
    dsimp only [F, b]
    nlinarith [t.property.1]
  filter_upwards [prod_mem_nhds (hf.continuousAt (lt_mem_nhds ht))
    ((open_gt hU b).mem_nhds hb)] with p hp
  exact lt_of_lt_of_le hp.1 (add_le_add_left
    (mul_le_mul_of_nonneg_left (le_of_lt hp.2) (sub_nonneg.mpr p.1.property.2)) _)

private instance [Nonempty X] : ContractibleSpace (Thick X) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨point x, ⟨{
    toContinuousMap := ⟨_,continuous_mix (point x)⟩
    map_zero_left := fun f ↦ mix_zero f _
    map_one_left := fun f ↦ mix_one f _ }⟩⟩

private instance : LocallyPathConnectedSpace (Thick X) := by
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro f U hU hf
  have hb := isTopologicalBasis_of_subbasis
    (show (inferInstance : TopologicalSpace (Thick X)) = generateFrom (subbase X) from rfl)
  obtain ⟨_, ⟨B,hB,rfl⟩,h,hsub⟩ := hb.mem_nhds_iff.mp (hU.mem_nhds hf)
  filter_upwards [hb.mem_nhds ⟨B,hB,rfl⟩ h] with g hg
  let p : Path f g :=
    { toFun := mix f g
      continuous_toFun := (continuous_mix g).comp (continuous_id.prodMk continuous_const)
      source' := mix_zero _ _
      target' := mix_one _ _ }
  refine ⟨p, fun t ↦ hsub (mem_sInter.mpr ?_)⟩
  intro V hv
  have hf' := mem_sInter.mp h V hv
  have hg' := mem_sInter.mp hg V hv
  obtain ⟨W,_,a,rfl⟩ := hB.2 hv
  change a < f.val W at hf'
  change a < g.val W at hg'
  change a < (1 - t.val) * f.val W + t.val * g.val W
  have h1 := mul_le_mul_of_nonneg_left (min_le_left (f.val W) (g.val W))
    (sub_nonneg.mpr t.property.2)
  have h2 := mul_le_mul_of_nonneg_left (min_le_right (f.val W) (g.val W)) t.property.1
  nlinarith [lt_min hf' hg']

private def CountablyT2 (X : Type) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, S.Countable → T2Space S

/-- Separate two finite subsets by opens that are disjoint on the countable set S. -/
private theorem separate {S A B : Set X} [T2Space S] (ha : A.Finite) (hb : B.Finite)
    (has : A ⊆ S) (hbs : B ⊆ S) (hab : Disjoint A B) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ S ∩ U ⊆ Vᶜ := by
  let i : S → X := Subtype.val
  have hk := (ha.preimage (show Set.InjOn i _ from Subtype.val_injective.injOn)).isCompact
  have hl := (hb.preimage (show Set.InjOn i _ from Subtype.val_injective.injOn)).isCompact
  obtain ⟨u,v,hu,hv,hau,hbv,hd⟩ := generalized_tube_lemma hk hl
    (isClosed_diagonal.isOpen_compl) (by
      rintro ⟨x,y⟩ ⟨hx,hy⟩ (hxy : x = y)
      subst y
      exact disjoint_left.mp hab hx hy)
  obtain ⟨U,ho,hu'⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V,hp,hv'⟩ := isOpen_induced_iff.mp hv
  subst u v
  refine ⟨U,V,ho,hp,?_,?_,?_⟩
  · exact fun x hx ↦ @hau ⟨x,has hx⟩ hx
  · exact fun x hx ↦ @hbv ⟨x,hbs hx⟩ hx
  · intro x hx hv
    let y : S := ⟨x,hx.1⟩
    exact hd (a := (y,y)) ⟨hx.2,hv⟩ rfl

private theorem unique (hc : CountablyT2 X) : UniqueSequentialLimitsSpace (Thick X) := by
  have le {u : ℕ → Thick X} {f g : Thick X} (hf : Tendsto u atTop (𝓝 f))
      (hg : Tendsto u atTop (𝓝 g)) (A : Set X) : f.val A ≤ g.val A := by
    obtain ⟨P,hp,hf'⟩ := f.supp
    obtain ⟨Q,hq,hg'⟩ := g.supp
    choose T ht hu using fun n ↦ (u n).supp
    let S := (P ∪ Q) ∪ ⋃ n, T n
    have : T2Space S := hc S ((hp.union hq).countable.union
      (countable_iUnion fun n ↦ (ht n).countable))
    obtain ⟨U,V,ho,hv,hpu,hqv,hd⟩ := separate (S := S) (hp.inter_of_left A)
      (hq.inter_of_left Aᶜ) (by unfold S; grind)
      (by unfold S; grind) (disjoint_left.mpr fun _ hx hy ↦ hy.2 hx.2)
    by_contra! h
    obtain ⟨a,ha,hb⟩ := exists_between h
    have h1 : a < f.val U := hb.trans_le (hf' _ _ hpu)
    have h2 : 1 - a < g.val V := by linarith [g.compl A,hg' _ _ hqv]
    obtain ⟨n,hn,hn'⟩ := ((hf.eventually ((open_gt ho a).eventually_mem h1)).and
      (hg.eventually ((open_gt hv (1-a)).eventually_mem h2))).exists
    have hd' : T n ∩ U ⊆ Vᶜ := fun x hx ↦ hd ⟨Or.inr (mem_iUnion.mpr ⟨n,hx.1⟩),hx.2⟩
    change a < (u n).val U at hn
    change 1 - a < (u n).val V at hn'
    linarith [hu n _ _ hd',(u n).compl V]
  exact ⟨fun hf hg ↦ ext fun A ↦ le_antisymm (le hf hg A) (le hg hf A)⟩

open WithOrigins in
private theorem doubled : CountablyT2 OmegaOnePlusOneDoubledEndpoint := by
  intro S hs
  have : T1Space OmegaOnePlusOneDoubledEndpoint := OmegaOnePlusOneDoubledEndpoint.t1Space
  let P : OmegaOnePlusOneDoubledEndpoint → OnePoint OmegaOne := proj
  let i : OmegaOne → OnePoint OmegaOne := (↑)
  let K := closure (i ⁻¹' (P '' S))
  have hk : IsCompact K := OmegaOne.omegaBounded _ ((hs.image P).preimage
    OnePoint.coe_injective)
  have ho : IsOpen (P ⁻¹' (i '' K)ᶜ) :=
    (hk.image OnePoint.continuous_coe).isClosed.isOpen_compl.preimage continuous_proj
  have iso (x : S) (hx : P x = OnePoint.infty) : IsOpen ({x} : Set S) := by
    obtain ⟨a,j,h⟩ := exists_mk x.val
    have ha : a = OnePoint.infty := by rw [← h] at hx; exact hx
    subst a
    let U : Set OmegaOnePlusOneDoubledEndpoint := P ⁻¹' (i '' K)ᶜ ∩ range (chart j)
    have hu : IsOpen U := ho.inter (isOpen_range_chart j)
    convert hu.preimage (continuous_subtypeVal (p := (· ∈ S))) using 1
    ext y
    constructor
    · rintro (rfl : y = x)
      exact ⟨show P y ∉ i '' K by rw [hx]; exact OnePoint.infty_notMem_image_coe,_,h⟩
    · rintro ⟨hy, b, hb⟩
      have : b = OnePoint.infty := by
        by_contra hn
        obtain ⟨z, hz⟩ := OnePoint.ne_infty_iff_exists.mp hn
        have hz' : i z = P y := by rw [← hb]; exact hz
        exact hy ⟨z,subset_closure ⟨y,y.property,hz'.symm⟩,hz'⟩
      subst b
      exact Subtype.ext (hb.symm.trans h)
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y hxy
  have hc : Continuous (P ∘ (Subtype.val : S → _)) := continuous_proj.comp continuous_subtypeVal
  by_cases he : P x = P y
  · have h : P x = OnePoint.infty := by
      by_contra hn
      obtain ⟨a,j,hx⟩ := exists_mk x.val
      obtain ⟨b,k,hy⟩ := exists_mk y.val
      apply hxy
      apply Subtype.ext
      rw [← hx,← hy] at he ⊢
      rw [← hx] at hn
      exact mk_eq_mk_iff.mpr ⟨he,fun ha ↦ (hn ha).elim⟩
    exact disjoint_of_disjoint_of_mem disjoint_compl_right ((iso x h).mem_nhds rfl)
      (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hxy))
  exact disjoint_of_map (Disjoint.mono (hc.tendsto x) (hc.tendsto y)
    (disjoint_nhds_nhds.mpr he))

private abbrev D := Thick OmegaOnePlusOneDoubledEndpoint

private instance : UniqueSequentialLimitsSpace D := unique doubled

private theorem not_coherent : ¬ CoherentSpace D := by
  intro h
  have : T1Space D := t1Space_of_uniqueSequentialLimitsSpace
  apply OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  have he : IsEmbedding (point : OmegaOnePlusOneDoubledEndpoint → D) := embedding
  have hi := h.isCompact_inter _ _ (hk.image he.continuous)
    (SmythPowerdomain.isSaturated_of_t1Space _) (hl.image he.continuous)
    (SmythPowerdomain.isSaturated_of_t1Space _)
  rw [← image_inter he.injective] at hi
  exact he.isInducing.isCompact_iff.mpr hi

private instance : LocallyInjectivelyPathConnectedSpace D :=
  locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

private instance : InjectivelyPathConnectedSpace D
    := injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

open CocompactOrders

private theorem ordinals : CountablyT2 (Co OmegaOne) := by
  intro S hs
  let i : S → OmegaOne := e.symm ∘ Subtype.val
  have hi : Function.Injective i := e.symm.injective.comp Subtype.val_injective
  have hr : (range i).Countable := by
    have : Countable S := hs.to_subtype
    exact countable_range _
  have hc : Continuous i := continuous_iff_continuousAt.mpr fun x ↦
    restore (OmegaOne.omegaBounded _ hr) (continuous_subtypeVal.tendsto x)
  exact t2Space_iff_disjoint_nhds.mpr fun x y h ↦
    disjoint_of_map (Disjoint.mono (hc.tendsto x) (hc.tendsto y)
      (disjoint_nhds_nhds.mpr (hi.ne h)))

private instance : Nonempty (Co OmegaOne) := ⟨e (Classical.arbitrary OmegaOne)⟩

private abbrev O := Thick (Co OmegaOne)

private instance : UniqueSequentialLimitsSpace O := unique ordinals

private instance : LocallyInjectivelyPathConnectedSpace O :=
  locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

private theorem not_filtered : ¬ WellFilteredSpace O := by
  have : T1Space O := t1Space_of_uniqueSequentialLimitsSpace
  exact obstruction (i := point) embedding.injective embedding.continuous

private theorem not_sober : ¬ SoberSpace O := fun _ ↦ not_filtered wellFilteredSpace_of_soberSpace

/-- TBE-OP-8888. Thicken the ordinal compactum with doubled endpoint. -/
public theorem op8888 : Curated100Frontier8888 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-9175. Convex neighbourhoods are path connected. -/
public theorem op9175 : Curated100Frontier9175 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-9205. Thicken the cocompact ordinal and contract to a point mass. -/
public theorem op9205 : Curated100Frontier9205 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_filtered⟩

/-- TBE-OP-9494. Unique sequential limits let us extract arcs from paths. -/
public theorem op9494 : Curated100Frontier9494 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_filtered⟩

/-- TBE-OP-9569. Sobriety would imply well-filteredness. -/
public theorem op9569 : Curated100Frontier9569 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9762. The compact sheets still intersect in a noncompact set. -/
public theorem op9762 : Curated100Frontier9762 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-9869. The embedded ordinal tails are compact with empty intersection. -/
public theorem op9869 : Curated100Frontier9869 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_filtered⟩

/-- TBE-OP-9938. Interpolation joins any two points. -/
public theorem op9938 : Curated100Frontier9938 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-10040. Contractibility gives simple connectedness. -/
public theorem op10040 : Curated100Frontier10040 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-10108. Local arc connectedness and unique sequential limits coexist. -/
public theorem op10108 : Curated100Frontier10108 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10516. Thicken the doubled endpoint and extract arcs. -/
public theorem op10516 : Curated100Frontier10516 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

end

end TopologyByExample.OpenProblems.Solutions.ConvexThickening

end _Consolidated_002

-- Source: DomainFactors.lean
section _Consolidated_003

/-!
# Fixed point products with a dense point in the second factor

Adjoin a point specializing to all old points in a space whose strict
specialization order admits a rank in the natural numbers. Iteration from the
new point has to stabilize. In a product with the real projective plane, the
first coordinate descends to the plane and the fixed point on the plane
leaves a fiber invariant.

Use the natural numbers with the upper topology for the failures of monotone
convergence, well-filteredness and sobriety.
Use the two-level noncoherent Alexandrov space for failure of coherence.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DomainFactors

open TopologyByExample.FixedPointProducts FrontierMined

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem fixed_extension (rank : Y → ℕ)
    (h : ∀ a b, SpecLE a b → rank b ≤ rank a → a = b) :
    FixedPointProperty (ClosedExtension Y) := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  let s : Y → ClosedExtension Y := ClosedExtension.some
  let t : ClosedExtension Y := ClosedExtension.point
  have step (a : Y) (ha : s a ⤳ f (s a)) :
      ∃ b : Y, f (s a) = s b ∧ s b ⤳ f (s b) ∧ SpecLE b a := by
    cases he : f (s a) with
    | point => exact (ClosedExtension.not_some_specializes_point a (he ▸ ha)).elim
    | coe b =>
      have hb := ha
      rw [he] at hb
      have he' := hb.map hf
      rw [he] at he'
      exact ⟨b, rfl, he', specLE_iff_specializes.mpr
        (ClosedExtension.isEmbedding_some.isInducing.specializes_iff.mp hb)⟩
  cases he : f t with
  | point => exact ⟨t, he⟩
  | coe x =>
    have hp : ∃ n : ℕ, ∃ a, rank a = n ∧ s a ⤳ f (s a) := by
      have hs := (ClosedExtension.point_specializes (s x)).map hf
      change f t ⤳ f (s x) at hs
      rw [he] at hs
      exact ⟨rank x, x, rfl, hs⟩
    obtain ⟨a, ha, hstep⟩ := Nat.find_spec hp
    obtain ⟨b, hb, hb', hba⟩ := step a hstep
    have hab : rank a ≤ rank b := ha.trans_le (Nat.find_min' hp ⟨b, rfl, hb'⟩)
    exact ⟨s a, hb.trans (congrArg s (h b a hba hab))⟩

private theorem fixed_prod [T1Space X] (hx : FixedPointProperty X)
    (hy : FixedPointProperty (ClosedExtension Y)) :
    FixedPointProperty (X × ClosedExtension Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx'⟩ := hx.out (fun x ↦ (f (x, ClosedExtension.point)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  obtain ⟨y, hy'⟩ := hy.out (fun y ↦ (f (x, y)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  have he := (ClosedExtension.point_specializes y).map
    (hf.fst.comp (continuous_const (y := x) |>.prodMk continuous_id))
  exact ⟨(x, y), Prod.ext (he.eq.symm.trans hx') hy'⟩

private abbrev N := RealProjectivePlane × ClosedExtension NatUpperSpace
private abbrev K := RealProjectivePlane × ClosedExtension NonCoherentAlexandrovSpace

private theorem n_fixed : FixedPointProperty N := by
  have := RealProjectivePlane.t2Space
  apply fixed_prod PolishSpaces.realProjectivePlane_fixedPointProperty
  apply fixed_extension NatUpperSpace.val
  intro a b h h'
  exact NatUpperSpace.ext (le_antisymm (NatUpperSpace.specLE_iff.mp h) h')

private theorem k_fixed : FixedPointProperty K := by
  have := RealProjectivePlane.t2Space
  apply fixed_prod PolishSpaces.realProjectivePlane_fixedPointProperty
  apply fixed_extension (fun x ↦ if x.val.isLeft then 0 else 1)
  intro a b h h'
  rcases NonCoherentAlexandrovSpace.specLE_iff.mp h with h | ⟨ha, hb⟩
  · exact h
  have hn : ¬b.val.isLeft := by
    cases hval : b.val <;> simp_all
  simp only [hn, Bool.false_eq_true, ↓reduceIte, ha, nonpos_iff_eq_zero, one_ne_zero] at h'

private theorem n_not_d : ¬DSpace N := by
  have := RealProjectivePlane.nonempty
  exact fun h ↦ NatUpperSpace.not_dSpace (ClosedExtension.dSpace_iff.mp (dSpace_prod_iff.mp h).2)

private theorem n_not_filtered : ¬WellFilteredSpace N := by
  have := RealProjectivePlane.nonempty
  exact fun _ ↦ NatUpperSpace.not_wellFilteredSpace (ClosedExtension.wellFilteredSpace_iff.mp
    (wellFilteredSpace_of_prod_right (X := RealProjectivePlane)))

private theorem n_not_sober : ¬SoberSpace N :=
  fun _ ↦ n_not_filtered wellFilteredSpace_of_soberSpace

private theorem k_not_coherent : ¬CoherentSpace K := by
  have := RealProjectivePlane.nonempty
  exact fun _ ↦ NonCoherentAlexandrovSpace.not_coherentSpace
    (ClosedExtension.coherentSpace_iff.mp (coherentSpace_of_prod_right (X := RealProjectivePlane)))


public section

/-- TBE-OP-8360. Fixed-point property, not torsion-free fundamental group, not well-filtered. -/
theorem op8360 : Curated100Frontier8360 := by
  exact ⟨N, inferInstance, n_fixed,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup,
    n_not_filtered⟩

/-- TBE-OP-8364. Fixed-point property, not aspherical, not well-filtered. -/
theorem op8364 : Curated100Frontier8364 := by
  exact ⟨N, inferInstance, n_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    n_not_filtered⟩

/-- TBE-OP-8387. Fixed-point property, not sober, not torsion-free fundamental group. -/
theorem op8387 : Curated100Frontier8387 := by
  exact ⟨N, inferInstance, n_fixed,
    n_not_sober,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-8392. Fixed-point property, not aspherical, not sober. -/
theorem op8392 : Curated100Frontier8392 := by
  exact ⟨N, inferInstance, n_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    n_not_sober⟩

/-- TBE-OP-8518. Fixed-point property, not aspherical, not $d$-space. -/
theorem op8518 : Curated100Frontier8518 := by
  exact ⟨N, inferInstance, n_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    n_not_d⟩

/-- TBE-OP-8524. Fixed-point property, not $d$-space, not torsion-free fundamental group. -/
theorem op8524 : Curated100Frontier8524 := by
  exact ⟨N, inferInstance, n_fixed,
    n_not_d,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-8729. Fixed-point property, not aspherical, not coherent. -/
theorem op8729 : Curated100Frontier8729 := by
  exact ⟨K, inferInstance, k_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    k_not_coherent⟩

/-- TBE-OP-8731. Fixed-point property, not coherent, not torsion-free fundamental group. -/
theorem op8731 : Curated100Frontier8731 := by
  exact ⟨K, inferInstance, k_fixed,
    k_not_coherent,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup⟩

end

end TopologyByExample.OpenProblems.Solutions.DomainFactors

end _Consolidated_003

-- Source: FixedPointWedges.lean
section _Consolidated_004

/-!
# Eight Polish witnesses from a single closed-point wedge

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FixedPointWedges

open PolishSpaces FrontierMined
open Spaces.TopologistsSineCurveChain
open Spaces.CountableMetricHedgehog (Hedgehog)

/-- Resolution of TBE-OP-5638. -/
theorem op5638 : PartialMatchIrrationalCoordinatePlaneHasDimAtMostOne :=
  Sweep29FIrrationalPlane.dimAtMostOne

/-- Resolution of TBE-OP-5639. -/
theorem op5639 : PartialMatchIrrationalCoordinatePlaneHasFiniteDimensional :=
  Sweep29FIrrationalPlane.finiteDimensional

/-- Resolution of TBE-OP-5776. -/
theorem op5776 : ¬ PartialMatchTopologistsSineCurveChainHasPathConnected :=
  not_pathPreconnectedSpace

/-- Resolution of TBE-OP-5771. -/
theorem op5771 : ¬ PartialMatchTopologistsSineCurveChainHasContractible :=
  fun (_ : ContractibleSpace Space) ↦ not_pathPreconnectedSpace contractible_pathPreconnected

private theorem connected : PreconnectedSpace Space := by
  let := fixedPoint
  exact fixedPointProperty_preconnected

/-- Resolution of TBE-OP-5389. -/
theorem op5389 : PolishSpacesRowMUA4x036ConnectedAndNotContractibleAndNotCompactAndLocallyCompact :=
  ⟨Space, inferInstance, not_compact, inferInstance, connected, op5771, inferInstance,
    separableSpace⟩

/-- Resolution of TBE-OP-5445. -/
theorem op5445 : PolishSpacesRowMUA4x094ConnectedAndNotPathConnectedAndNotCompactAndLocallHCC537D :=
  ⟨Space, inferInstance, not_compact, inferInstance, connected, inferInstance,
    not_pathPreconnectedSpace, separableSpace⟩

private abbrev Cube := ℕ → unitInterval
private abbrev Core := ClosedPointWedge Space Cube
private abbrev Bouquet := ClosedPointWedge Core Hedgehog

private structure Profile (X : Type) [TopologicalSpace X] : Prop where
  complete : IsCompletelyMetrizableSpace X
  sep : SeparableSpace X
  fpp : FixedPointProperty X
  noLocal : ¬ LocallyCompactSpace X
  noPath : ¬ PathPreconnectedSpace X
  noLC : ¬ LocallyConnectedSpace X
  noCount : ¬ CountableDimensionalSpace X
  noDisp : ¬ HasCountableDispersionSet X
  noBi : ¬ BihomogeneousSpace X

-- Each summand contributes a different obstruction, preserved by the two wedges.
private theorem profile : Profile Bouquet := by
  let := separableSpace
  let := fixedPoint
  let : Nonempty Space := nonempty_of_fixedPointProperty
  let : HasClosedPoint Space := hasClosedPoint_of_t1Space
  let : HasClosedPoint Cube := hasClosedPoint_of_t1Space
  let : HasClosedPoint Core := ClosedPointWedge.hasClosedPoint
  let := Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace
  let := Spaces.CountableMetricHedgehog.separable
  let := Spaces.CountableMetricHedgehog.fpp
  let : Nonempty Hedgehog := nonempty_of_fixedPointProperty
  let : HasClosedPoint Hedgehog := hasClosedPoint_of_t1Space
  let : IsCompletelyMetrizableSpace Bouquet :=
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr
      ⟨ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
        inferInstance⟩
  let : SeparableSpace Bouquet := ClosedPointWedge.separableSpace_iff.mpr
    ⟨ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, inferInstance⟩
  let : SigmaCompactSpace Bouquet := ClosedPointWedge.sigmaCompactSpace_iff.mpr
    ⟨ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
      Spaces.CountableMetricHedgehog.sigmaCompactSpace⟩
  have hn : ¬ LocallyCompactSpace Bouquet := by
    intro h
    let : WeaklyLocallyCompactSpace Hedgehog :=
      (ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp
        (inferInstance : WeaklyLocallyCompactSpace Bouquet)).2
    exact HedgehogSweep.not_locallyCompact inferInstance
  refine ⟨inferInstance, inferInstance, wedge_fixedPointProperty_iff.mpr
    ⟨wedge_fixedPointProperty_iff.mpr ⟨fixedPoint, fixedPointProperty_hilbertCube⟩,
      inferInstance⟩, hn, ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    exact not_pathPreconnectedSpace (ClosedPointWedge.pathPreconnectedSpace_iff.mp
      (ClosedPointWedge.pathPreconnectedSpace_iff.mp h).1).1
  · intro h
    let := (ClosedPointWedge.locallyConnectedSpace_iff.mp
      (ClosedPointWedge.locallyConnectedSpace_iff.mp h).1).1
    exact not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      not_compact fixedPoint
  · intro h
    let : CountableDimensionalSpace Cube := (wedge_countableDimensional_iff.mp
      (wedge_countableDimensional_iff.mp h).1).2
    exact not_weaklyInfiniteDimensionalSpace_hilbertCube
      countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  · intro h
    exact hilbertCube_not_hasCountableDispersionSet (wedge_hasCountableDispersionSet_iff.mp
      (wedge_hasCountableDispersionSet_iff.mp h).1).2
  · intro h
    let : HomogeneousSpace Bouquet := bihomogeneous_homogeneous
    exact hn homogeneous_sigmaCompact_t2_baire_locallyCompact

private theorem noContract : ¬ ContractibleSpace Bouquet :=
  fun _ ↦ profile.noPath contractible_pathPreconnected

private theorem noFinite : ¬ FiniteDimensionalSpace Bouquet := by
  intro h
  let := profile.complete
  let := profile.sep
  exact profile.noCount finiteDimensional_secondCountable_regular_countableDimensional

private theorem noOne : ¬ DimAtMostOneSpace Bouquet :=
  fun _ ↦ noFinite dimAtMostOne_finiteDimensional

/-- Resolution of TBE-OP-5364. -/
theorem op5364 : PolishSpacesRowMUA3x009NotHasCountableDispersionSetAndFixedPointPropertyAHF557BD :=
  ⟨Bouquet, inferInstance,
    (fun _ ↦ by let := profile.complete; exact profile.noLocal inferInstance),
    profile.complete, profile.fpp, profile.noDisp,
    profile.sep⟩

/-- Resolution of TBE-OP-5373. -/
theorem op5373 : PolishSpacesRowMUA3x018NotLocallyConnectedAndFixedPointPropertyAndNotDimAH9C2BD5 :=
  ⟨Bouquet, inferInstance,
    profile.complete, noOne, profile.fpp, profile.noLC,
    profile.sep⟩

/-- Resolution of TBE-OP-5421. -/
theorem op5421 : PolishSpacesRowMUA3x069NotContractibleAndFixedPointPropertyAndNotFiniteDiH6C066C :=
  ⟨Bouquet, inferInstance,
    profile.complete, noContract, noFinite, profile.fpp,
    profile.sep⟩

/-- Resolution of TBE-OP-5480. -/
theorem op5480 : PolishSpacesRowMUA3x129NotContractibleAndFixedPointPropertyAndNotCountablHD924BE :=
  ⟨Bouquet, inferInstance,
    profile.complete, noContract, profile.noCount, profile.fpp,
    profile.sep⟩

/-- Resolution of TBE-OP-5481. -/
theorem op5481 : PolishSpacesRowMUA3x130NotHasCountableDispersionSetAndFixedPointPropertyAH3369A1 :=
  ⟨Bouquet, inferInstance,
    profile.complete, profile.fpp, profile.noDisp, profile.noLocal,
    profile.sep⟩

/-- Resolution of TBE-OP-5505. -/
theorem op5505 : PolishSpacesRowMUA4x154NotContractibleAndFixedPointPropertyAndNotBihomogeH1D646B :=
  ⟨Bouquet, inferInstance,
    profile.noBi, profile.complete, noContract, noOne, profile.fpp,
    profile.sep⟩

/-- Resolution of TBE-OP-5512. -/
theorem op5512 : PolishSpacesRowMUA3x161NotPathConnectedAndFixedPointPropertyAndNotDimAtMostOne :=
  ⟨Bouquet, inferInstance,
    profile.complete, noOne, profile.fpp, profile.noPath,
    profile.sep⟩

/-- Resolution of TBE-OP-5513. -/
theorem op5513 : PolishSpacesRowMUA3x162NotLocallyConnectedAndFixedPointPropertyAndNotFiniHA117B4 :=
  ⟨Bouquet, inferInstance,
    profile.complete, noFinite, profile.fpp, profile.noLC,
    profile.sep⟩

end TopologyByExample.OpenProblems.Solutions.FixedPointWedges

end

end _Consolidated_004

-- Source: OrbitReuse.lean
section _Consolidated_005

/-!
# Homogeneity and homeomorphism group examples

We combine facts about specific spaces from earlier solutions with product
transfer theorems. The cofinite factor obstructs Hausdorffness, and the discrete
factor obstructs connectedness and the homeomorphism fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OrbitReuse

open HomeoGroups PolishSpaces FrontierMined

private theorem disconnected (Y : Type) [TopologicalSpace Y] [Nonempty Y] :
    ¬PreconnectedSpace (ℕ × Y) := by
  intro h
  have : PreconnectedSpace ℕ := preconnectedSpace_of_prod_left (Y := Y)
  exact not_subsingleton ℕ subsingleton_of_preconnected_totallyDisconnected

private theorem noFixed (Y : Type) [TopologicalSpace Y] :
    ¬HomeomorphismFixedPointProperty (ℕ × Y) := by
  intro h
  have : HomeomorphismFixedPointProperty ℕ := (prod_hfpp_reflects (X := ℕ) (Y := Y)).1
  exact not_subsingleton ℕ discrete_hfpp_subsingleton

private theorem notHausdorff (X : Type) [TopologicalSpace X] [Nonempty X] :
    ¬T2Space (X × CofiniteTopology ℕ) :=
  fun h ↦ CofiniteNat.not_t2Space (t2Space_prod_iff.mp h).2

private theorem cofiniteProd : BihomogeneousSpace (ℕ × CofiniteTopology ℕ) := by
  have : StronglyTwoHomogeneousSpace ℕ := discrete_stronglyTwoHomogeneous
  have : StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := cofiniteNat_stronglyTwoHomogeneous
  have : BihomogeneousSpace ℕ := stronglyTwoHomogeneous_bihomogeneous
  have : BihomogeneousSpace (CofiniteTopology ℕ) := stronglyTwoHomogeneous_bihomogeneous
  exact prod_bihomogeneous

private theorem notTwo : ¬StronglyTwoHomogeneousSpace (ℕ × CofiniteTopology ℕ) := by
  intro h
  have := stronglyTwoHomogeneous_not_connected_totallySeparated (disconnected (CofiniteTopology ℕ))
  exact notHausdorff ℕ inferInstance

private theorem longNotMetric : ¬MetrizableSpace LongLine := by
  intro h
  let := pseudoMetrizableSpaceUniformity LongLine
  have := pseudoMetrizableSpaceUniformity_countably_generated LongLine
  exact LongLine.not_compactSpace (compactSpace_iff_seqCompactSpace.mpr inferInstance)

private theorem rayNotTwo : ¬StronglyTwoHomogeneousSpace OpenLongRay :=
  fun _ ↦ SpaceProperties.OpenLongRayHomeo.not_bihomogeneous_openLongRay
    stronglyTwoHomogeneous_bihomogeneous

private theorem fewOrbits : FinitelyManyOrbitsSpace (ℕ × Prop) := by
  have : StronglyTwoHomogeneousSpace ℕ := discrete_stronglyTwoHomogeneous
  have : BihomogeneousSpace ℕ := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace ℕ := bihomogeneous_homogeneous
  have : FinitelyManyOrbitsSpace ℕ := homogeneous_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace Prop := finite_finitelyManyOrbits
  exact prod_finitelyManyOrbits

private theorem cubeFixed : HomeomorphismFixedPointProperty (ℕ → unitInterval) := by
  have := fixedPointProperty_hilbertCube
  exact fixedPointProperty_hfpp

public section

/-- TBE-OP-5026. A countable sum of cofinite spaces. -/
theorem op5026 :
    HomeomorphismGroupsRowMUA3x013BihomogeneousAndNotStrongly2HomogeneousAndNH07069E := by
  exact ⟨ℕ × CofiniteTopology ℕ, inferInstance, fun _ ↦ notHausdorff ℕ t0_admitsGroup_t2,
    cofiniteProd, notTwo, inferInstance⟩

/-- TBE-OP-5028. The open long ray is strongly locally homogeneous and nonmetrizable. -/
theorem op5028 :
    HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable := by
  exact ⟨OpenLongRay, inferInstance,
    fun _ ↦ OpenLongRay.not_paracompactSpace paracompactSpace_of_pseudoMetrizableSpace,
    TbeOp5689.proved, inferInstance, inferInstance⟩

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- TBE-OP-5030. The compact example with discontinuous inversion has a nonopen orbit. -/
theorem op5030 :
    HomeomorphismGroupsRowMUA3x017NotCompactOpenHomeoGroupAndNotStronglyLocalHC95CF8 := by
  exact ⟨Point, inferInstance, inversion_fails, fun _ ↦ TbeOp5569.disproved slh_openOrbits,
    inferInstance, inferInstance⟩

/-- TBE-OP-5041. A disconnected bihomogeneous space with no compatible group. -/
theorem op5041 :
    HomeomorphismGroupsRowMUA3x028BihomogeneousAndNotAdmitsTopologicalGroupStH93F7CA := by
  exact ⟨ℕ × CofiniteTopology ℕ, inferInstance, fun _ ↦ notHausdorff ℕ t0_admitsGroup_t2,
    cofiniteProd, disconnected _, inferInstance⟩

/-- TBE-OP-5044. A non-Hausdorff product separates two homogeneity conditions. -/
theorem op5044 :
    HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E := by
  exact ⟨ℕ × CofiniteTopology ℕ, inferInstance, cofiniteProd,
    fun _ ↦ notHausdorff ℕ inferInstance, notTwo, inferInstance⟩

/-- TBE-OP-5045. The long line is strongly 2-homogeneous and nonmetrizable. -/
theorem op5045 :
    HomeomorphismGroupsRowMUA3x032Strongly2HomogeneousAndT2AndNotMetrizable := by
  exact ⟨LongLine, inferInstance, longNotMetric, TbeOp5650.proved, inferInstance, inferInstance⟩

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- TBE-OP-5056. Homeomorphisms fix the apex of the compact example. -/
theorem op5056 :
    HomeomorphismGroupsRowMUA3x043NotCompactOpenHomeoGroupAndHomeomorphismFixHAC9257 := by
  exact ⟨Point, inferInstance, inversion_fails, TbeOp5568.proved, inferInstance, inferInstance⟩

/-- TBE-OP-5058. Countably many copies of a convergent sequence. -/
theorem op5058 :
    HomeomorphismGroupsRowMUA3x045NotCompactOpenHomeoGroupAndNotOpenOrbitsAndHC30900 := by
  exact ⟨ℕ × OnePoint ℕ, inferInstance, SpaceProperties.NatProdOpcHomeo.not_compactOpenHomeoGroup,
    noFixed _, TbeOp5591.disproved, inferInstance⟩

/-- TBE-OP-5077. Apply the compact-open criterion to the open long ray. -/
theorem op5077 :
    HomeomorphismGroupsRowMUA4x064CompactOpenHomeoGroupAndNotStrongly2HomogenHE19E47 := by
  have := OpenLongRay.locallyInjectivelyPathConnectedSpace
  exact ⟨OpenLongRay, inferInstance, locallyCompact_locallyConnected_t2_compactOpenHomeoGroup,
    inferInstance, rayNotTwo, TbeOp5689.proved, inferInstance⟩

/-- TBE-OP-5083. The Hilbert cube has uncountably many homeomorphisms. -/
theorem op5083 :
    HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268 := by
  refine ⟨ℕ → unitInterval, inferInstance, ?_, cubeFixed, TbeOp5631.proved, inferInstance⟩
  intro h
  have : StronglyTwoHomogeneousSpace (ℕ → unitInterval) := TbeOp5631.proved
  have : BihomogeneousSpace (ℕ → unitInterval) := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace (ℕ → unitInterval) := bihomogeneous_homogeneous
  have : Finite (ℕ → unitInterval) := compact_t2_homogeneous_countableHomeo_finite
  exact not_finite (ℕ → unitInterval)

/-- TBE-OP-5085. A supported homeomorphism missing a whole horizontal
section cannot change any real coordinate, by constancy on cofinite fibres. -/
theorem op5085 :
    HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3 := by
  have : StronglyTwoHomogeneousSpace ℝ := real_stronglyTwoHomogeneous
  have : StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := cofiniteNat_stronglyTwoHomogeneous
  have : BihomogeneousSpace ℝ := stronglyTwoHomogeneous_bihomogeneous
  have : BihomogeneousSpace (CofiniteTopology ℕ) := stronglyTwoHomogeneous_bihomogeneous
  refine ⟨ℝ × CofiniteTopology ℕ, inferInstance, fun _ ↦ notHausdorff ℝ t0_admitsGroup_t2,
    prod_bihomogeneous, ?_, inferInstance⟩
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne (CofiniteTopology ℕ)
  obtain ⟨U, ho, hu, hs, ht⟩ := h.out (0, a) (Prod.snd ⁻¹' {b}ᶜ)
    (isClosed_singleton.isOpen_compl.preimage continuous_snd) hab
  have he : (fun x : ℝ ↦ (x, a)) ⁻¹' U = {0} := by
    ext x
    constructor
    · intro hx
      obtain ⟨e, he, hf⟩ := ht (x, a) hx (0, a) hu
      have hb := hf (x, b) (fun hxb ↦ hs hxb rfl)
      have eq := CofiniteNat.eq_of_continuous
        (f := fun y ↦ (e (x, y)).1)
        (continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id))) b a
      rw [he, hb] at eq
      exact eq
    · rintro rfl
      exact hu
  have ho' := ho.preimage (show Continuous (fun x : ℝ ↦ (x, a)) from
    continuous_id.prodMk continuous_const)
  rw [he] at ho'
  have hc : IsClopen ({0} : Set ℝ) := ⟨isClosed_singleton, ho'⟩
  have h1 : (1 : ℝ) ∈ ({0} : Set ℝ) := hc.eq_univ (Set.singleton_nonempty _) ▸ trivial
  exact one_ne_zero h1

/-- TBE-OP-5086. The open long ray is not strongly 2-homogeneous. -/
theorem op5086 :
    HomeomorphismGroupsRowMUA4x073NotStrongly2HomogeneousAndStronglyLocallyHoH4CA8ED := by
  exact ⟨OpenLongRay, inferInstance, inferInstance, rayNotTwo, TbeOp5689.proved,
    inferInstance, inferInstance⟩

/-- TBE-OP-5093. Countably many copies of the Sierpiński space have finitely many orbits. -/
theorem op5093 :
    HomeomorphismGroupsRowMUA4x080FinitelyManyOrbitsAndNotOpenOrbitsAndNotHomH33B117 := by
  exact ⟨ℕ × Prop, inferInstance, disconnected _, fewOrbits, noFixed _,
    TbeOp5590.disproved, inferInstance⟩

/-- TBE-OP-5100. First countability rules out a compatible group on the long line. -/
theorem op5100 :
    HomeomorphismGroupsRowMUA4x087CompactOpenHomeoGroupAndStrongly2HomogeneouHAB93C1 := by
  have := LongLine.locallyInjectivelyPathConnectedSpace
  exact ⟨LongLine, inferInstance, fun _ ↦ longNotMetric firstCountable_t0_admitsGroup_metrizable,
    LongLine.not_compactSpace, locallyCompact_locallyConnected_t2_compactOpenHomeoGroup,
    TbeOp5650.proved, inferInstance⟩

/-- TBE-OP-5101. The real direct sum witnesses failure of the compact-open condition. -/
theorem op5101 :
    HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable := by
  exact ⟨RealDirectSum, inferInstance, RealDirectSum.not_compactOpenHomeoGroup,
    TbeOp5708.disproved, inferInstance, inferInstance⟩

/-- TBE-OP-5108. The nonopen orbit in the sum precludes strong local homogeneity. -/
theorem op5108 :
    HomeomorphismGroupsRowMUA4x095FinitelyManyOrbitsAndNotHomeomorphismFixedPHA08CB4 := by
  exact ⟨ℕ × Prop, inferInstance, disconnected _, fewOrbits, noFixed _,
    fun _ ↦ TbeOp5590.disproved slh_openOrbits, inferInstance⟩

/-- TBE-OP-5113. Use the countable power of the real line. -/
theorem op5113 :
    HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1 := by
  exact ⟨ℕ → ℝ, inferInstance, realPower_not_compactOpenHomeoGroup, inferInstance, inferInstance,
    inferInstance, TbeOp5716.disproved⟩

open Spaces.RationalAffinePlaneCoLineSpace in
/-- TBE-OP-5117. The rational affine plane with the co-line topology. -/
theorem op5117 :
    HomeomorphismGroupsRowMUA3x104NotTorsionHomeomorphismGroupAndStrongly2HomH4DBD1B := by
  have := t1Space
  exact ⟨Space, inferInstance, stronglyTwoHomogeneousSpace,
    not_stronglyLocallyHomogeneousSpace, inferInstance, TbeOp5702.disproved⟩

/-- TBE-OP-5118. The Hilbert cube has a nonabelian homeomorphism group. -/
theorem op5118 :
    HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2 := by
  refine ⟨ℕ → unitInterval, inferInstance, ?_, cubeFixed, TbeOp5631.proved, inferInstance⟩
  intro h
  have : StronglyTwoHomogeneousSpace (ℕ → unitInterval) := TbeOp5631.proved
  have : DiscreteTopology (ℕ → unitInterval) := stronglyTwoHomogeneous_abelian_t0_discrete
  have := cubeFixed
  exact not_subsingleton (ℕ → unitInterval) discrete_hfpp_subsingleton

end

end TopologyByExample.OpenProblems.Solutions.OrbitReuse

end _Consolidated_005

-- Source: PseudoArcExtension/Swaps.lean
section _Consolidated_006

/-!
# Interchanging points by extending a subcontinuum homeomorphism

Let K be the smallest subcontinuum containing two distinct points in the
same composant. Within K the two points lie in different composants.
Apply the extension theorem first to two singletons in K, then to K itself.
The latter extension can fix any specified point outside the composant.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set Topology TopologicalSpace PolishSpaces PseudoArcChains

noncomputable section

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
/-- Restricting to a subcontinuum preserves the existence of fine taut chains. -/
theorem FineChains.restrict (hf : FineChains X) {K : Set X} (hk : IsConnected K) :
    FineChains K := by
  intro ε hε
  obtain ⟨C, hcov, ht, hm⟩ := hf ε hε
  exact subchain hk C hcov ht hm

/-- Points in different composants can be interchanged by matching two singletons
and prescribing the other endpoint. -/
theorem swap_distinct (hNest : HasNestedSubcontinua X) (hf : FineChains X) {p q : X}
    (h : q ∉ composant p) : ∃ g : X ≃ₜ X, g p = q ∧ g q = p := by
  let x : ({p} : Set X) := ⟨p, rfl⟩
  let e := Homeomorph.homeomorphOfUnique ({p} : Set X) ({q} : Set X)
  have he : (e x : X) = q := (e x).property
  have h' : p ∉ composant (e x : X) := by
    rw [he]
    exact fun h' ↦ h (mem_composant_symm h')
  have hne (y : X) : ({y} : Set X) ≠ univ := by
    obtain ⟨z, hz⟩ := exists_ne y
    exact fun h ↦ hz (mem_singleton_iff.mp (h ▸ mem_univ z))
  obtain ⟨g, hg, hgq⟩ := extend_with_endpoint hNest hf
    isCompact_singleton isPreconnected_singleton (hne p)
    isCompact_singleton isPreconnected_singleton (hne q) e x h h'
  exact ⟨g, (hg x).trans he, hgq⟩

/-- A pair in a common composant can be interchanged while fixing a point
outside that composant. -/
theorem swap_with_fixed_point (hNest : HasNestedSubcontinua X) (hf : FineChains X)
    (hi : IndecomposableSpace X) {p q z : X} (h : q ∈ composant p) (hz : z ∉ composant p) :
    ∃ g : X ≃ₜ X, g p = q ∧ g q = p ∧ g z = z := by
  by_cases heq : p = q
  · exact ⟨Homeomorph.refl X, heq, heq.symm, rfl⟩
  obtain ⟨K, hk, hc, hne, hp, hq, hdist⟩ := minimal_pair hNest h
  let x : K := ⟨p, hp⟩
  let y : K := ⟨q, hq⟩
  have hcon : IsConnected K := ⟨⟨p, hp⟩, hc⟩
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hcon
  let : Nontrivial K := ⟨x, y, fun hxy ↦ heq (congrArg Subtype.val hxy)⟩
  have hn : HasNestedSubcontinua K :=
    hNest.of_injective continuous_subtypeVal Subtype.val_injective
  obtain ⟨e, hex, hey⟩ := swap_distinct hn (hf.restrict hcon) hdist
  have hz' : z ∉ composant (e x : X) := by
    have he : (e x : X) = q := congrArg Subtype.val hex
    rw [he]
    exact fun hzq ↦ hz (hi.mem_composant_trans h hzq)
  obtain ⟨g, hg, hgz⟩ := extend_with_endpoint hNest hf hk hc hne hk hc hne e x hz hz'
  exact ⟨g, (hg x).trans (congrArg Subtype.val hex),
    (hg y).trans (congrArg Subtype.val hey), hgz⟩

open PseudoArcConstruction FrontierMined

/-- The planar construction provides fine taut covering chains. -/
theorem fineChains_pseudoArc : FineChains Space := by
  intro ε hε
  obtain ⟨C, hm⟩ := exists_stageChain_hasMesh hε
  exact ⟨C.toOpenChain, C.cover, C.taut, hm⟩

/-- TBE-OP-5697. The pseudo-arc is bihomogeneous. -/
theorem pseudoArc_bihomogeneous : PartialMatchPseudoArcHasBihomogeneous := by
  apply PseudoArcSwaps.bihomogeneous_iff_swaps_in_composants.mpr
  intro x y h
  obtain ⟨z, hz⟩ : ∃ z, z ∉ composant x := by
    by_contra! h
    exact pseudoArc_indecomposable.composant_ne_univ x (eq_univ_of_forall h)
  obtain ⟨g, hg, hg', _⟩ := swap_with_fixed_point hasNestedSubcontinua fineChains_pseudoArc
    pseudoArc_indecomposable h hz
  exact ⟨g, hg, hg'⟩

/-- TBE-OP-5586. The countable power of the pseudo-arc is bihomogeneous. -/
theorem countablePower_bihomogeneous : PartialMatchCountablePowerPseudoArcHasBihomogeneous :=
  PseudoArcSwaps.countablePower_bihomogeneous pseudoArc_bihomogeneous

/-- TBE-OP-5382. The pseudo-arc witnesses the Polish existence statement. -/
theorem polish_witness :
    PolishSpacesRowMUA3x029TotallyPathDisconnectedAndBihomogeneousAndNotCountH2ABE74 :=
  PseudoArcSwaps.polish_witness pseudoArc_bihomogeneous

end

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end

end _Consolidated_006

-- Source: SineColumn.lean
section _Consolidated_007

/-!
# A meagre anticompact fixed point space without pseudocompactness

Start with the noncompact chain of closed topologist's sine curves. The
column refinement preserves its fixed point property. An unbounded continuous
real function on the original space stays continuous in the refinement.
Products with the real projective plane supply the homotopy obstructions.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SineColumn

open TopologyByExample.FixedPointProducts ColumnRefinement FrontierMined
open Spaces.TopologistsSineCurveChain

private structure Profile (X : Type) [TopologicalSpace X] : Prop where
  nonempty : Nonempty X
  fixed : FixedPointProperty X
  anti : AnticompactSpace X
  submetric : SubmetrizableSpace X
  nonpseudo : ¬PseudocompactSpace X
  semi : ¬SemiregularSpace X
  countMeta : ¬CountablyMetacompactSpace X
  meagre : IsMeagre (univ : Set X)

private theorem example_space : ∃ (X : Type) (_ : TopologicalSpace X), Profile X := by
  have := fixedPoint
  have := separableSpace
  have : Nontrivial Space := by
    by_contra h
    have := not_nontrivial_iff_subsingleton.mp h
    exact not_compact inferInstance
  have : PreconnectedSpace Space := PolishSpaces.fixedPointProperty_preconnected
  have : ConnectedSpace Space := { toNonempty := inferInstance }
  have hn : ¬PseudocompactSpace Space := by
    intro _
    have : CountablyCompactSpace Space :=
      countablyCompactSpace_of_limitPointCompact
        limitPointCompact_of_normalSpace_of_pseudocompactSpace
    exact not_compact compactSpace_of_metacompactSpace_of_countablyCompactSpace
  obtain ⟨R, hr, hd⟩ := exists_countable_dense Space
  obtain ⟨p, -⟩ := Frame.exists_frame hr hd
  refine ⟨Space, p.topology, @Profile.mk Space p.topology inferInstance p.fixedPointProperty
    p.anticompact p.submetrizableSpace ?_ p.not_semiregular p.not_countablyMetacompact p.meagre⟩
  intro hp
  exact hn (@PseudocompactSpace.of_surjective Space Space p.topology _ hp id
    (continuous_id_of_le p.finer) Function.surjective_id)

private theorem product_space : ∃ (X : Type) (_ : TopologicalSpace X),
    FixedPointProperty X ∧ ¬PseudocompactSpace X ∧
    ¬TorsionFreeFundamentalGroupSpace X ∧ ¬AsphericalSpace X := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.nonempty
  have := h.submetric
  have := h.anti
  have := RealProjectivePlane.nonempty
  have := RealProjectivePlane.pathPreconnectedSpace
  refine ⟨RealProjectivePlane × X, inferInstance,
    fixedPoint_prod PolishSpaces.realProjectivePlane_fixedPointProperty h.fixed, ?_,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical⟩
  exact fun _ ↦ h.nonpseudo (pseudocompactSpace_of_prod_right (X := RealProjectivePlane))

public section

/-- TBE-OP-8753. Fixed-point property, neither Baire nor pseudocompact. -/
theorem op8753 : Curated100Frontier8753 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.nonempty
  exact ⟨X, t, h.fixed, fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty h.meagre,
    h.nonpseudo⟩

/-- TBE-OP-9330. A meagre fixed-point space without pseudocompactness. -/
theorem op9330 : Curated100Frontier9330 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, h.nonpseudo, not_not_intro h.meagre⟩

/-- TBE-OP-9752. A sequentially discrete fixed-point space without pseudocompactness. -/
theorem op9752 : Curated100Frontier9752 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.submetric
  have := h.anti
  exact ⟨X, t, h.fixed, AnticompactSpace.sequentiallyDiscreteSpace, h.nonpseudo⟩

/-- TBE-OP-10223. The fundamental group can have torsion in this class. -/
theorem op10223 : Curated100Frontier10223 := by
  obtain ⟨X, t, hf, hn, ht, -⟩ := product_space
  exact ⟨X, t, hf, hn, ht⟩

/-- TBE-OP-10232. Asphericity can also fail. -/
theorem op10232 : Curated100Frontier10232 := by
  obtain ⟨X, t, hf, hn, -, ha⟩ := product_space
  exact ⟨X, t, hf, ha, hn⟩

/-- TBE-OP-10545. An anticompact fixed-point space without pseudocompactness. -/
theorem op10545 : Curated100Frontier10545 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.anti, h.fixed, h.nonpseudo⟩

/-- TBE-OP-10591. The same example fails metacompactness. -/
theorem op10591 : Curated100Frontier10591 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.nonpseudo⟩

/-- TBE-OP-10636. The same example fails countable paracompactness. -/
theorem op10636 : Curated100Frontier10636 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.nonpseudo⟩

/-- TBE-OP-10673. Nontrivial convergent sequences are absent. -/
theorem op10673 : Curated100Frontier10673 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.anti
  exact ⟨X, t, h.fixed, not_hasNontrivialConvergentSequence_of_anticompactSpace, h.nonpseudo⟩

/-- TBE-OP-10705. The same example fails countable metacompactness. -/
theorem op10705 : Curated100Frontier10705 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, h.countMeta, h.nonpseudo⟩

/-- TBE-OP-10993. The same example fails normality. -/
theorem op10993 : Curated100Frontier10993 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.submetric
  exact ⟨X, t, h.fixed, fun _ ↦ h.semi inferInstance, h.nonpseudo⟩

/-- TBE-OP-10994. The same example fails semiregularity. -/
theorem op10994 : Curated100Frontier10994 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, h.nonpseudo, h.semi⟩

end

end TopologyByExample.OpenProblems.Solutions.SineColumn

end _Consolidated_007

-- Source: TbeOp0172/Corollaries.lean
section _Consolidated_008

/-!
# Decomposition questions for homogeneous indecomposable curves

A graph quotient over a generic base admits two independent circle maps.
This rules out both solenoids and tree-like continua. An open and closed
surjection with tree-like fibers would pass dependence of circle maps up
from the solenoid quotient, giving the same contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit1GeneralContinuaAlgCp

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {X : Type} [TopologicalSpace X]
  [T2Space X] [CompactSpace X]

/-- No open and closed surjection to a solenoid can have all fibers tree-like. -/
theorem no_decomposition (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (q : C.seq.Point → X) (hq : IsQuotientMap q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)
    {Y : Type} [TopologicalSpace Y] (p : X → Y) (hy : PearlTopologyProceedings1.IsSolenoid Y)
    (hp : Continuous p) (ho : IsOpenMap p) (hcl : IsClosedMap p) (hs : Surjective p)
    (ht : ∀ y, IsTreeLikeContinuum ↥(p ⁻¹' {y})) : False := by
  have : T2Space Y := by
    obtain ⟨m, -, ⟨e⟩⟩ := hy
    exact e.symm.t2Space
  exact C.not_dependent hT h0 q hq he
    (dependent_of_pullback p hp (lift_through p hp ho hcl hs ht) (dependent_of_solenoid hy))

/-- The three formulations of Rogers's decomposition question all have negative
answers in the presence of this homogeneous indecomposable graph quotient. -/
theorem no_solenoid_decompositions (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (q : C.seq.Point → X) (hq : IsQuotientMap q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)
    (hc : IsMetricContinuum X) (hh : IsHomogeneousSpace X) (hi : IsIndecomposableContinuum X)
    (h1 : CoveringDimLe 1 X) (hz : ¬CoveringDimLe 0 X) :
    (¬RogersHomogeneousIndecomposableCurveSolenoidDecomposition) ∧
    (¬PearlTopologyProceedings2.Lewis91RogersCyclicIndecomposableHomogeneousCurveSolenoidQuotient) ∧
    (¬PearlTopologyProceedings1.PearlF21IndecompCyclicHomogCurveSolenoidDecomp) := by
  have hcy := C.essential hT h0 q hq he
  have hns := C.not_solenoid hT h0 q hq he
  have hnt : ¬IsTreeLikeContinuum X := by
    intro ht
    obtain ⟨f, hf, hn⟩ := C.without_angle hT h0 q hq he
    exact hn (tree_cover_lift X ht f hf)
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨m, p, hm, ⟨-, hp, ho, hcl, hs, -⟩, ht⟩ := h X hc h1 hz hh hi hcy hns
    exact C.no_decomposition hT h0 q hq he p ⟨m, hm, ⟨Homeomorph.refl _⟩⟩ hp ho hcl hs
      (fun y ↦ (ht y).1)
  · rcases h X hc hi hh h1 hz hcy with h | ⟨m, p, hm, ⟨-, hp, ho, hcl, hs, -⟩, ht⟩
    · exact hns h
    · exact C.no_decomposition hT h0 q hq he p ⟨m, hm, ⟨Homeomorph.refl _⟩⟩ hp ho hcl hs
        (fun y ↦ (ht y).1)
  · obtain ⟨Y, _, p, hy, hp, ho, hcl, hs, ht⟩ := h X hc h1 hz hi hh hnt hns
    exact C.no_decomposition hT h0 q hq he p hy hp ho hcl hs ht

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end

end _Consolidated_008

-- Source: TbeOp1151/Character.lean
section _Consolidated_009

/-!
# A character detecting the identity map of the quaternionic sphere

Modulo null-homotopic maps, pointwise multiplication is commutative. Indeed each map can
be replaced in its homotopy class by one trivial on a prescribed hemisphere, so two maps
have representatives with disjoint nonidentity sets. The identity map has nontrivial
class. A character of the quotient detects it, and local constancy of the quotient map
gives continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set TbeOp0464
open scoped Quaternion Topology

private abbrev Maps := C(ThreeSphere, ThreeSphere)

/-! ### Compressing a hemisphere to one point -/

private def northVec (x : ThreeSphere) : ℍ :=
  1 + max 0 (-2 * x.val.re) • x.val

private theorem northVec_ne (x : ThreeSphere) {r : ℝ} (hr : 0 ≤ r) :
    northVec x ≠ r • (-x.val) := by
  intro he
  let a := max 0 (-2 * x.val.re)
  have ha : 0 ≤ a := le_max_left _ _
  have h₁ : (1 : ℍ) = (r + a) • (-x.val) := by
    rw [add_smul, smul_neg a, ← sub_eq_add_neg]
    exact eq_sub_of_add_eq he
  have h₂ := congrArg norm h₁
  rw [norm_one, norm_smul, norm_neg, norm_eq_of_mem_sphere, mul_one,
    Real.norm_of_nonneg (add_nonneg hr ha)] at h₂
  rw [← h₂, one_smul] at h₁
  have hx : x.val = -1 := by rw [h₁, neg_neg]
  simp only [hx, QuaternionAlgebra.re_neg, QuaternionAlgebra.re_one, mul_neg, mul_one, neg_neg,
      Nat.ofNat_nonneg, sup_of_le_right, a] at h₂
  linarith

private theorem northVec_ne_zero (x : ThreeSphere) : northVec x ≠ 0 := by
  simpa only [ne_eq, smul_neg, zero_smul, neg_zero] using northVec_ne x (le_refl (0 : ℝ))

private def north : Maps where
  toFun x := ⟨NormedSpace.normalize (northVec x), mem_sphere_zero_iff_norm.mpr
    (NormedSpace.norm_normalize (northVec_ne_zero x))⟩
  continuous_toFun := by
    have h : Continuous northVec := by
      have hx : Continuous (fun x : ThreeSphere ↦ x.val) := continuous_subtypeVal
      exact continuous_const.add
        ((continuous_const.max
          (continuous_const.mul (Quaternion.continuous_re.comp hx))).smul hx)
    exact ((h.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (northVec_ne_zero x)).smul h).subtype_mk _

private def south : Maps := ⟨fun x ↦ -north (-x), (north.continuous.comp continuous_neg).neg⟩

private theorem north_eq (x : ThreeSphere) (hx : 0 ≤ x.val.re) : north x = 1 := by
  apply Subtype.ext
  change NormedSpace.normalize (northVec x) = 1
  rw [northVec, max_eq_left (by linarith : -2 * x.val.re ≤ 0), zero_smul, add_zero]
  exact NormedSpace.normalize_eq_self_of_norm_eq_one norm_one

private theorem south_eq (x : ThreeSphere) (hx : x.val.re ≤ 0) : south x = -1 := by
  change -north (-x) = -1
  exact congrArg Neg.neg (north_eq _ (by simpa))

private theorem north_ne (x : ThreeSphere) : north x ≠ -x := by
  intro h
  apply northVec_ne x (norm_nonneg (northVec x))
  have hn : NormedSpace.normalize (northVec x) = -x.val := congrArg Subtype.val h
  simpa only [hn] using (NormedSpace.norm_smul_normalize (northVec x)).symm

private theorem north_homotopic : north.Homotopic (ContinuousMap.id ThreeSphere) :=
  homotopic_of_ne_neg _ _ north_ne

private theorem south_homotopic : south.Homotopic (ContinuousMap.id ThreeSphere) := by
  apply homotopic_of_ne_neg
  intro x h
  exact north_ne (-x) (by rw [neg_neg]; exact neg_inj.mp h)

/-! ### The quotient by null-homotopic maps -/

private instance nullNormal : nullGroup.Normal where
  conj_mem := by
    rintro f ⟨H⟩ g
    exact ⟨{
      toFun := fun z ↦ g z.2 * H z * (g z.2)⁻¹
      continuous_toFun := by fun_prop
      map_zero_left := by simp only [ContinuousMap.Homotopy.apply_zero, ContinuousMap.mul_apply,
          ContinuousMap.inv_apply, implies_true]
      map_one_left := by simp only [ContinuousMap.Homotopy.apply_one, ContinuousMap.one_apply,
          mul_one, mul_inv_cancel, implies_true]
    }⟩

private abbrev Q := Maps ⧸ nullGroup

private def project : Maps →* Q := QuotientGroup.mk' nullGroup

private theorem project_eq {f g : Maps} (h : f.Homotopic g) : project f = project g := by
  obtain ⟨H⟩ := h.symm
  apply QuotientGroup.eq.mpr
  exact ⟨{
    toFun := fun z ↦ (f z.2)⁻¹ * H z
    continuous_toFun := by fun_prop
    map_zero_left := by simp only [ContinuousMap.Homotopy.apply_zero, ContinuousMap.mul_apply,
        ContinuousMap.inv_apply, implies_true]
    map_one_left := by simp only [ContinuousMap.Homotopy.apply_one, inv_mul_cancel,
        ContinuousMap.one_apply, implies_true]
  }⟩

private theorem project_const (a : ThreeSphere) : project (ContinuousMap.const _ a) = 1 := by
  have := CWManifolds.threeSphere_pathConnectedSpace
  apply QuotientGroup.eq_one_iff _ |>.mpr
  exact ContinuousMap.homotopic_const_iff.mpr (PathConnectedSpace.joined a 1)

private def based (f u : Maps) (a : ThreeSphere) : Maps :=
  f.comp u * (ContinuousMap.const _ (f a))⁻¹

private theorem project_based (f u : Maps) (a : ThreeSphere)
    (hu : u.Homotopic (ContinuousMap.id ThreeSphere)) : project (based f u a) = project f := by
  rw [based, map_mul, map_inv, project_const, inv_one, mul_one]
  exact project_eq ((ContinuousMap.Homotopic.refl f).comp hu)

private theorem project_comm (f g : Maps) : project f * project g = project g * project f := by
  have hc : based f north 1 * based g south (-1) = based g south (-1) * based f north 1 := by
    ext x : 1
    rcases le_total 0 x.val.re with h | h
    · simp only [based, ContinuousMap.mul_apply, ContinuousMap.comp_apply, north_eq x h,
        ContinuousMap.inv_apply, ContinuousMap.const_apply, mul_inv_cancel, one_mul, mul_one]
    · simp only [based, ContinuousMap.mul_apply, ContinuousMap.comp_apply, ContinuousMap.inv_apply,
        ContinuousMap.const_apply, south_eq x h, mul_inv_cancel, mul_one, one_mul]
  rw [← project_based f north 1 north_homotopic, ← project_based g south (-1) south_homotopic,
    ← map_mul, hc, map_mul]

private instance quotientComm : CommGroup Q where
  mul_comm a b := by
    obtain ⟨f, rfl⟩ := QuotientGroup.mk'_surjective nullGroup a
    obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective nullGroup b
    exact project_comm f g

private theorem project_locallyConstant : IsLocallyConstant project := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro f
  have h : ∀ᶠ g : Maps in 𝓝 f, ∀ x ∈ (univ : Set ThreeSphere), g x ≠ -(f x) := by
    apply isCompact_univ.eventually_forall_of_forall_eventually
    intro x _
    have ho : IsOpen {z : Maps × ThreeSphere | z.1 z.2 ≠ -(f z.2)} :=
      isOpen_ne_fun continuous_eval (f.continuous.comp continuous_snd).neg
    exact ho.mem_nhds (fun he ↦ id_notMem_antipodeLocus ⟨f x, he⟩)
  filter_upwards [h] with g hg
  exact project_eq (homotopic_of_ne_neg g f fun x ↦ hg x (mem_univ _))

private theorem project_id_ne : project (ContinuousMap.id ThreeSphere) ≠ 1 := by
  intro h
  have h₀ : (ContinuousMap.id ThreeSphere).Homotopic 1 := (QuotientGroup.eq_one_iff _).mp h
  exact CWManifolds.threeSphere_not_contractible
    ((contractible_iff_id_nullhomotopic _).mpr ⟨1, h₀⟩)

/-- A continuous homomorphism to a compact Hausdorff abelian group kills all the
null-homotopic maps and detects the identity map of the sphere. We take the circle as
the target, using the separating characters from the solution to TBE-OP-1944. -/
theorem exists_character :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (f : C(ThreeSphere, ThreeSphere) →* K),
      IsTopologicalGroup K ∧ T2Space K ∧ CompactSpace K ∧ Continuous f ∧
        (∀ g : G, f g.toMap = 1) ∧ f (ContinuousMap.id ThreeSphere) ≠ 1 := by
  let a := Additive.ofMul (project (ContinuousMap.id ThreeSphere))
  have ha : a ≠ 0 := project_id_ne
  let c : Additive Q →+ AddCircle (1 : ℚ) := TbeOp1944.separatingCharacter a
  let ψ : Q →* Multiplicative (AddCircle (1 : ℝ)) :=
    AddMonoidHom.toMultiplicativeRight (TbeOp1944.ratCircleToRealCircle.comp c)
  refine ⟨Multiplicative (AddCircle (1 : ℝ)), inferInstance, inferInstance, ψ.comp project,
    inferInstance, inferInstance, inferInstance, (project_locallyConstant.comp ψ).continuous,
    ?_, ?_⟩
  · intro g
    have hg : project g.toMap = 1 := (QuotientGroup.eq_one_iff _).mpr g.null
    rw [MonoidHom.comp_apply, hg, map_one]
  · change TbeOp1944.ratCircleToRealCircle (c a) ≠ 0
    rw [Ne, map_eq_zero_iff _ TbeOp1944.ratCircleToRealCircle_injective]
    exact TbeOp1944.separatingCharacter_apply_self ha

end TopologyByExample.OpenProblems.Solutions.TbeOp1151

end

end _Consolidated_009

-- Source: TbeOp5022.lean
section _Consolidated_010

/-!
# TBE-OP-5022: a CDH, not strongly locally homogeneous space, uncountably many homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x009NotCountableHomeomorphismGroupAndNotStronglHF9ADD9`.
The witness is the either-or space (the sum of the open extension of the discrete reals and a
two-point discrete space): it is $T_0$, countable dense homogeneous and not strongly locally
homogeneous (`TbeOp5020.cdh_eitherOr`, `TbeOp5020.not_slh_eitherOr`), and its homeomorphism group
is uncountable (`TbeOp5599.disproved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5022

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5022 holds, witnessed by the either-or space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x009NotCountableHomeomorphismGroupAndNotStronglHF9ADD9 :=
  ⟨_, inferInstance, TbeOp5020.cdh_eitherOr, TbeOp5599.disproved, TbeOp5020.not_slh_eitherOr,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5022

end

end _Consolidated_010
