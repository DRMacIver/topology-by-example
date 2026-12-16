/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrderCover
import all TopologyByExample.Theorems.LocalOrderCover
public import TopologyByExample.Theorems.WeakSphere
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Asphericity of locally orderable spaces

With vanishing first homology, a path connected subset meets each ordered chart
in a convex set by the degree-zero Mayer–Vietoris sequence. Clamping compact
sets in one chart at a time then contracts maps of compact Hausdorff spaces.
Apply this to the universal covers of refined path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function CategoryTheory
open scoped unitInterval

namespace TopologyByExample
namespace OrderedContraction

universe u v

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private def point (x : X) : SingularHomology ℤ X 0 :=
  singularHomologyMap ℤ (ContinuousMap.const (ULift.{u} Unit) x) 0
    ((pathConnectedSingularHomologyZeroEquiv ℤ).symm 1)

private theorem point_nonzero (x : X) : point x ≠ 0 := by
  intro h
  have he := congrArg (singularHomologyZeroAug ℤ X) h
  rw [point, singularHomologyZeroAug_naturality, ← pathConnectedSingularHomologyZeroEquiv_apply,
    LinearEquiv.apply_symm_apply, map_zero] at he
  exact one_ne_zero he

private theorem point_map (f : C(X, Y)) (x : X) :
    singularHomologyMap ℤ f 0 (point x) = point (f x) := by
  unfold point
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp]
  rfl

private theorem point_joined {x y : X} (h : Joined x y) : point x = point y := by
  obtain ⟨p⟩ := h
  have he : (ContinuousMap.const (ULift.{u} Unit) x).Homotopic (ContinuousMap.const _ y) :=
    ⟨{ toFun := fun z ↦ p z.1
       continuous_toFun := p.continuous.comp continuous_fst
       map_zero_left := fun _ ↦ p.source
       map_one_left := fun _ ↦ p.target }⟩
  unfold point
  rw [singularHomologyMap_congr_homotopic ℤ he]

private theorem point_separated {A B : Set X} (ha : IsOpen A) (hb : IsOpen B)
    (hc : A ∪ B = univ) (hd : Disjoint A B) {a b : X} (h1 : a ∈ A) (h2 : b ∈ B) :
    point a ≠ point b := by
  intro e
  let x := (⟨a, h1⟩ : A)
  let y := (⟨b, h2⟩ : B)
  have hz : mayerVietorisOut ℤ A B 0 (point x, -point y) = 0 := by
    rw [mayerVietorisOut_apply, map_neg, point_map, point_map, ← sub_eq_add_neg, sub_eq_zero]
    exact e
  obtain ⟨z, hz'⟩ := (mayerVietoris_exact_mid ℤ ha hb hc 0 _).mp hz
  have : IsEmpty (A ∩ B : Set X) := ⟨fun t ↦ disjoint_left.mp hd t.property.1 t.property.2⟩
  rw [(isEmpty_singularHomology_subsingleton ℤ 0).elim z 0, map_zero] at hz'
  exact point_nonzero x (congrArg Prod.fst hz'.symm)

private theorem compare [ht : TrivialFirstHomologySpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (h : U ∪ V = univ) (a b : ↥(U ∩ V))
    (hp : Joined (mvInclUVToU U V a) (mvInclUVToU U V b))
    (hq : Joined (mvInclUVToV U V a) (mvInclUVToV U V b)) :
    point a = point b := by
  have hz : mayerVietorisIn ℤ U V 0 (point a - point b) = 0 := by
    rw [map_sub, sub_eq_zero, mayerVietorisIn_apply, mayerVietorisIn_apply,
      point_map, point_map, point_map, point_map, point_joined hp, point_joined hq]
  obtain ⟨z, hz'⟩ := (mayerVietoris_exact_left ℤ hu hv h 0 _).mp hz
  rw [ht.out.elim z 0, map_zero] at hz'
  exact sub_eq_zero.mp hz'.symm

/-- Vanishing first homology forces path connected sets to meet every open path
connected ordered chart in an order-convex set. -/
theorem chart_convex [T1Space X] [TrivialFirstHomologySpace X] {U V : Set X}
    (hu : IsPathConnected U) (hv : IsOpen V) [PathConnectedSpace V]
    [LinearOrder V] [OrderTopology V] : OrdConnected ((Subtype.val : V → X) ⁻¹' U) := by
  constructor
  intro a ha b hb p hp
  by_contra h
  have hap : a < p := lt_of_le_of_ne hp.1 fun he ↦ h (he ▸ ha)
  have hpb : p < b := lt_of_le_of_ne hp.2 fun he ↦ h (he.symm ▸ hb)
  let W := ({p.val} : Set X)ᶜ
  have hw : IsOpen W := isClosed_singleton.isOpen_compl
  have hc : W ∪ V = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x = p.val
    · exact Or.inr (hx ▸ p.property)
    exact Or.inl hx
  have hsub : U ⊆ W := fun _ h' e ↦ h (show p.val ∈ U from (show _ = p.val from e) ▸ h')
  let a' : ↥(W ∩ V) := ⟨a, hsub ha, a.property⟩
  let b' : ↥(W ∩ V) := ⟨b, hsub hb, b.property⟩
  let i := mvInclUVToV W V
  have he := compare hw hv hc a' b'
    (((hu.joinedIn _ ha _ hb).mono hsub).joined_subtype) (PathConnectedSpace.joined _ _)
  have hi : i ⁻¹' Iio p ∪ i ⁻¹' Ioi p = univ := by
    apply eq_univ_of_forall
    intro t
    exact lt_or_gt_of_ne (fun h ↦ t.property.1 (congrArg Subtype.val h))
  exact point_separated (isOpen_Iio.preimage i.continuous) (isOpen_Ioi.preimage i.continuous)
    hi (disjoint_left.mpr fun _ hl hr ↦ (not_lt_of_ge (le_of_lt hl)) hr) hap hpb he

private theorem clamp [PathConnectedSpace X] [LinearOrder X] [OrderTopology X]
    {K : Set X} (hk : IsCompact K) (c : X) :
    ∃ H : C(I × X, X), (∀ x ∈ K, H (0, x) = x) ∧ (∀ x, H (1, x) = c) ∧
      ∀ (A : Set X), OrdConnected A → c ∈ A → ∀ t x, x ∈ A → H (t, x) ∈ A := by
  obtain ⟨m, _, hm⟩ := (hk.insert c).exists_isMinOn (insert_nonempty _ _) continuousOn_id
  obtain ⟨M, _, hM⟩ := (hk.insert c).exists_isMaxOn (insert_nonempty _ _) continuousOn_id
  obtain ⟨p⟩ := PathConnectedSpace.joined m c
  obtain ⟨q⟩ := PathConnectedSpace.joined M c
  refine ⟨⟨fun z ↦ max (min (p z.1) c) (min z.2 (max (q z.1) c)), ?_⟩, ?_, ?_, ?_⟩
  · fun_prop
  · intro x hx
    have hlo : m ≤ x := hm (mem_insert_of_mem _ hx)
    have hhi : x ≤ M := hM (mem_insert_of_mem _ hx)
    dsimp
    rw [p.source, q.source, min_eq_left (hhi.trans (le_max_left _ _)),
      max_eq_right ((min_le_left _ _).trans hlo)]
  · intro x
    dsimp
    rw [p.target, q.target, max_self, min_self, max_eq_left (min_le_right _ _)]
  intro A ho hc t x hx
  dsimp
  rcases le_total x c with h | h
  · rw [min_eq_left (h.trans (le_max_right _ _))]
    exact ho.out hx hc ⟨le_max_right _ _, max_le (min_le_right _ _) h⟩
  exact ho.out hc hx ⟨le_max_of_le_right (le_min h (le_max_right _ _)),
    max_le ((min_le_right _ _).trans h) (min_le_left _ _)⟩

variable {Z : Type v} [TopologicalSpace Z]

private theorem push [CompactSpace Z] [T2Space Z] [T1Space X] [TrivialFirstHomologySpace X]
    {U V : Set X} (hu : IsOpen U) (hu' : IsPathConnected U) (hv : IsOpen V)
    [PathConnectedSpace V] [LinearOrder V] [OrderTopology V] (hc : (U ∩ V).Nonempty)
    (f : C(Z, X)) (hf : ∀ z, f z ∈ U ∪ V) :
    ∃ g : C(Z, X), (∀ z, g z ∈ U) ∧ f.Homotopic g := by
  classical
  obtain ⟨c, hx, hy⟩ := hc
  let v : V := ⟨c, hy⟩
  let S := (f ⁻¹' U)ᶜ
  have hs : IsClosed S := (hu.preimage f.continuous).isClosed_compl
  have hsv : S ⊆ f ⁻¹' V := fun z hz ↦ (hf z).resolve_left hz
  obtain ⟨K, hk, hk', hk₀, hk₁⟩ :=
    exists_compact_closed_between hs.isCompact (hv.preimage f.continuous) hsv
  obtain ⟨r, hr, hr', hrI⟩ :=
    exists_continuous_zero_one_of_isClosed isOpen_interior.isClosed_compl hs
      (disjoint_left.mpr fun _ h h' ↦ h (hk₀ h'))
  let τ : C(Z, I) := ⟨fun z ↦ ⟨r z, hrI z⟩, r.continuous.subtype_mk _⟩
  have τ₀ {z} (h : z ∉ interior K) : τ z = 0 := Subtype.ext (hr h)
  have τ₁ {z} (h : z ∈ S) : τ z = 1 := Subtype.ext (hr' h)
  let q : Z → V := fun z ↦ if h : f z ∈ V then ⟨f z, h⟩ else v
  have hq {z} (h : z ∈ K) : (q z).val = f z := by simp [q, show f z ∈ V from hk₁ h]
  have hqc : ContinuousOn q K :=
    IsInducing.subtypeVal.continuousOn_iff.mpr (f.continuous.continuousOn.congr fun z hz ↦ hq hz)
  obtain ⟨H, h₀, h₁, hA⟩ := clamp (hk.image_of_continuousOn hqc) v
  let m : I × Z → X := fun w ↦ (H (w.1 * τ w.2, q w.2)).val
  have m₀ (t : I) (z : Z) (hz : z ∈ K) (ht : t * τ z = 0) : m (t, z) = f z := by
    dsimp [m]
    rw [ht, h₀ _ (mem_image_of_mem _ hz), hq hz]
  let k : I × Z → X := fun w ↦ if w.2 ∈ K then m w else f w.2
  have hkcont : Continuous k := by
    apply continuous_if
    · rintro ⟨t, z⟩ h
      have hm : z ∈ K :=
        (frontier_subset_iff_isClosed.mpr
          (show IsClosed {w : I × Z | w.2 ∈ K} from hk'.preimage continuous_snd)) h
      have hz : z ∉ interior K := fun hz ↦ h.2
        (interior_maximal (preimage_mono interior_subset) (isOpen_interior.preimage continuous_snd)
          (show (t, z) ∈ Prod.snd ⁻¹' interior K from hz))
      exact m₀ t z hm (by rw [τ₀ hz, mul_zero])
    · have hcl : closure {w : I × Z | w.2 ∈ K} = {w | w.2 ∈ K} :=
        (hk'.preimage continuous_snd).closure_eq
      rw [hcl]
      exact (continuous_subtypeVal.comp H.continuous).comp_continuousOn
        ((continuous_fst.mul (τ.continuous.comp continuous_snd)).continuousOn.prodMk
          (hqc.comp continuous_snd.continuousOn fun _ h ↦ h))
    exact (f.continuous.comp continuous_snd).continuousOn
  refine ⟨⟨fun z ↦ k (1, z), hkcont.comp (continuous_const.prodMk continuous_id)⟩,
    fun z ↦ ?_, ⟨{
      toFun := k
      continuous_toFun := hkcont
      map_zero_left := ?_
      map_one_left := fun _ ↦ rfl }⟩⟩
  · change k (1,z) ∈ U
    by_cases h : f z ∈ U
    · by_cases hz : z ∈ K
      · simp only [k, ite_eq_left hz, m]
        exact hA _ (chart_convex hu' hv) hx _ _ (show (q z).val ∈ U from (hq hz).symm ▸ h)
      simpa only [k, ite_eq_right hz] using h
    have hz : z ∈ S := h
    simp only [k, ite_eq_left (interior_subset (hk₀ hz)), m, τ₁ hz, one_mul, h₁]
    exact hx
  intro z
  dsimp [k]
  split
  · exact m₀ _ _ ‹_› (zero_mul _)
  rfl

/-- An open path connected region where all maps of a given source contract in the ambient
space. -/
private def Good (Z : Type v) [TopologicalSpace Z] (U : Set X) : Prop :=
  IsOpen U ∧ IsPathConnected U ∧ ∀ f : C(Z, X), (∀ z, f z ∈ U) → f.Nullhomotopic

private theorem chart [CompactSpace Z] {V : Set X} (hv : IsOpen V)
    [PathConnectedSpace V] (ho : ∃ o : LinearOrder V, @OrderTopology V _ o.toPreorder) :
    Good Z V := by
  obtain ⟨o, ht⟩ := ho
  refine ⟨hv, isPathConnected_iff_pathConnectedSpace.mpr inferInstance, ?_⟩
  intro f hf
  obtain ⟨c⟩ := (inferInstance : PathConnectedSpace V).nonempty
  let q : C(Z, V) := ⟨fun z ↦ ⟨f z, hf z⟩, f.continuous.subtype_mk _⟩
  obtain ⟨H, h₀, h₁, _⟩ := clamp (isCompact_range q.continuous) c
  exact ⟨c.val, ⟨{
    toFun := fun w ↦ (H (w.1, q w.2)).val
    continuous_toFun := continuous_subtypeVal.comp
      (H.continuous.comp (continuous_fst.prodMk (q.continuous.comp continuous_snd)))
    map_zero_left := fun z ↦ congrArg Subtype.val (h₀ _ (mem_range_self z))
    map_one_left := fun z ↦ congrArg Subtype.val (h₁ _) }⟩⟩

section

variable [CompactSpace Z] [T2Space Z] [T1Space X] [TrivialFirstHomologySpace X]

private theorem Good.enlarge {U V : Set X} (h : Good Z U) (hv : IsOpen V)
    [PathConnectedSpace V] (ho : ∃ o : LinearOrder V, @OrderTopology V _ o.toPreorder)
    (hc : (U ∩ V).Nonempty) : Good Z (U ∪ V) := by
  obtain ⟨o, ht⟩ := ho
  refine ⟨h.1.union hv, h.2.1.union (isPathConnected_iff_pathConnectedSpace.mpr inferInstance)
    hc, ?_⟩
  intro f hf
  obtain ⟨g, hg, he⟩ := push h.1 h.2.1 hv hc f hf
  obtain ⟨x, hx⟩ := h.2.2 g hg
  exact ⟨x, he.trans hx⟩

open LocalOrderCover

private theorem Good.extend [PreconnectedSpace X] (h : OrderedBasis X) {U : Set X}
    (hu : Good Z U) (x : X) : ∃ W : Set X, Good Z W ∧ U ⊆ W ∧ x ∈ W := by
  let A := {y : X | ∃ W : Set X, Good Z W ∧ U ⊆ W ∧ y ∈ W}
  have hA : A.Nonempty := by
    obtain ⟨a, ha⟩ := hu.2.1.nonempty
    exact ⟨a, U, hu, subset_rfl, ha⟩
  have hop : IsOpen A := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro y ⟨W, hw, he, hy⟩
    exact ⟨W, fun z hz ↦ ⟨W, hw, he, hz⟩, hw.1, hy⟩
  have hcl : IsClosed A := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    obtain ⟨V, hv, hyV, _, hp, ho⟩ := h y univ isOpen_univ trivial
    refine ⟨V, ?_, hv, hyV⟩
    rintro z hz ⟨W, hw, he, hz'⟩
    exact hy ⟨W ∪ V, hw.enlarge hv ho ⟨z, hz', hz⟩, he.trans subset_union_left, Or.inr hyV⟩
  exact (show x ∈ A from (show IsClopen A from ⟨hcl, hop⟩).eq_univ hA ▸ mem_univ x)

/-- In the presence of an ordered basis and vanishing first homology, all maps of compact
Hausdorff spaces into the connected ambient space contract. -/
theorem compact_null [ConnectedSpace X] (h : OrderedBasis X) (f : C(Z, X)) :
    f.Nullhomotopic := by
  classical
  choose V hv hm _ hp ho using fun x ↦ h x univ isOpen_univ trivial
  have hs (s : Finset X) : ∃ U : Set X, Good Z U ∧ ∀ i ∈ s, V i ⊆ U := by
    induction s using Finset.induction_on with
    | empty =>
      obtain ⟨a⟩ := (inferInstance : Nonempty X)
      exact ⟨V a, chart (hv a) (ho a), fun i hi ↦ (Finset.notMem_empty i hi).elim⟩
    | @insert a s _ ih =>
      obtain ⟨U, hu, hi⟩ := ih
      obtain ⟨W, hw, he, hm'⟩ := hu.extend h a
      refine ⟨W ∪ V a, hw.enlarge (hv a) (ho a) ⟨a, hm', hm a⟩, ?_⟩
      intro i h
      rcases Finset.mem_insert.mp h with rfl | hi'
      · exact subset_union_right
      exact (hi i hi').trans (he.trans subset_union_left)
  obtain ⟨s, hs'⟩ := (isCompact_range f.continuous).elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  obtain ⟨U, hu, hi⟩ := hs s
  exact hu.2.2 f fun z ↦ iUnion₂_subset hi (hs' (mem_range_self z))

end

open LocalOrderCover CWComplexes

private theorem weak [ConnectedSpace X] [TrivialFirstHomologySpace X] (h : OrderedBasis X) :
    LocalHomotopy.WeakContractible X := by
  have : LocallyOrderableSpace X := by
    constructor
    intro x
    obtain ⟨V, hv, hx, _, _, ho⟩ := h x univ isOpen_univ trivial
    exact ⟨V, hv.mem_nhds hx, ho⟩
  have := LocallyOrderableSpace.locally_hausdorff (X := X)
  have := LocallyHausdorffSpace.t1 (X := X)
  exact ⟨inferInstance, fun _ ↦ compact_null h⟩

/-- Asphericity can be tested in the refined path components. -/
theorem of_layers (h : ∀ x : X, AsphericalSpace (Layer x)) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have hn' : 0 < n := by omega
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hv (p : GenLoop (Fin n) X x) (t : Fin n → I) : Joined x (p.val t) :=
    (isPathConnected_range p.val.continuous).subset_pathComponent
      ⟨0, p.property _ ⟨⟨0, hn'⟩, Or.inl rfl⟩⟩ (mem_range_self t)
  let lift (p : GenLoop (Fin n) X x) : GenLoop (Fin n) (Layer x) (root x) :=
    ⟨⟨fun t ↦ ⟨p.val t, hv p t⟩, LocalOrderCover.continuous_iff.mpr p.val.continuous⟩,
      fun t ht ↦ LocalOrderCover.ext (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (lift p) (lift q) :=
    Quotient.exact (((h x).out (root x) n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  obtain ⟨H⟩ := hh
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  exact ⟨{
    toFun := fun u ↦ (H u).val
    continuous_toFun := (down x).continuous.comp H.continuous
    map_zero_left := fun t ↦ congrArg Layer.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Layer.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Layer.val (H.prop' s t ht)
  }⟩

private theorem simple [SimplyConnectedSpace X] [LocallyOrderableSpace X] :
    AsphericalSpace X := by
  apply of_layers
  intro x
  have : SimplyConnectedSpace (Layer x) := by
    rw [simply_connected_iff_loops_nullhomotopic]
    exact ⟨inferInstance, fun _ _ ↦ LocalOrderCover.liftHomotopy
      (SimplyConnectedSpace.paths_homotopic _ _)⟩
  have := simplyConnected_trivialFirstHomology (X := Layer x)
  exact LocalHomotopy.aspherical_of_weak (weak (orderedBasis_layer x))

/-- All locally orderable spaces are aspherical. -/
theorem aspherical [LocallyOrderableSpace X] : AsphericalSpace X := by
  apply of_layers
  intro x
  have h := orderedBasis_layer x
  have hp := PathCover.quotientCover (x := root x) h.semiSimple
  have := PathCover.simplyConnected hp.isCoveringMap
  have := h.cover hp.isCoveringMap
  have := simple (X := PathCover (root x))
  exact isCoveringMap_aspherical_of_aspherical hp.isCoveringMap hp.surjective

end OrderedContraction

end TopologyByExample
