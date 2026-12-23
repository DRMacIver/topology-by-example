/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ThreeLayers
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.NovakNormalReduction
public import TopologyByExample.Theorems.SmallCountablyCompactSets
import TopologyByExample.Spaces.TinyBundle019
import TopologyByExample.Theorems.LeafBundle017
import TopologyByExample.Theorems.SeqDiscreteTransfers
import TopologyByExample.Theorems.ScatteredClusters
import TopologyByExample.Theorems.Separation
import TopologyByExample.Operators.Product

/-!
# Spaces with three layers

Three spaces of the form `TopologyByExample.ThreeLayers`. Two of them are countable. Their layers
are subsets of the third power of the Arens–Fort space, which has no nontrivial convergent
sequences.
In the first one the upper layers are disjoint, and the space is totally separated and semiregular
but not regular. In the second one the upper layers have a common point, and its two copies do not
have disjoint closed neighbourhoods.

The layers of the third space are subsets of the space of ultrafilters on the natural numbers. The
upper layers are equal. They and the lower layer are countably compact sets with at most `𝔠` points.

## Main definitions

* `TopologyByExample.ThreeLayers.CountableSpace`: the countable spaces.
* `TopologyByExample.ThreeLayers.UltrafilterSpace`: the countably compact space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThreeLayers

/-! ### The countable spaces -/

open ArensFort in
/-- The layers of the countable spaces. The point `(p, p, p)`, where `p` is the point of the
Arens–Fort space that is not isolated, belongs to the first upper layer, and it belongs to the
second one if the parameter is `true`. -/
def countableSets (s : Bool) : Option Bool → Set (ArensFort × ArensFort × ArensFort)
  | none => {x | x.1 ≠ basePoint ∧ x.2.1 = basePoint ∧ x.2.2 = basePoint}
  | some false => {x | (x.1 ≠ basePoint ∧ x.2.1 ≠ basePoint ∧ x.2.2 = basePoint) ∨
      x = (basePoint, basePoint, basePoint)}
  | some true => {x | (x.1 ≠ basePoint ∧ x.2.1 = basePoint ∧ x.2.2 ≠ basePoint) ∨
      (s = true ∧ x = (basePoint, basePoint, basePoint))}

/-- The countable spaces with three layers. -/
abbrev CountableSpace (s : Bool) := ThreeLayers (countableSets s)

namespace CountableSpace

variable {s : Bool}

/-- The upper layers are disjoint from the lower layer. -/
theorem disjoint_sets (b : Bool) : Disjoint (countableSets s (some b)) (countableSets s none) := by
  refine disjoint_left.2 fun x hx hx' ↦ ?_
  cases b
  · rcases hx with hx | rfl
    · exact hx.2.1 hx'.2.1
    · exact hx'.1 rfl
  · rcases hx with hx | ⟨-, rfl⟩
    · exact hx.2.2 hx'.2.2
    · exact hx'.1 rfl

/-- The lower layer lies in the closure of both upper layers. -/
theorem subset_closure (b : Bool) : countableSets s none ⊆ closure (countableSets s (some b)) := by
  rintro ⟨m, _, _⟩ ⟨hm, rfl, rfl⟩
  have h := ArensFort.basePoint_mem_closure_compl
  cases b
  · refine map_mem_closure (f := fun n ↦ (m, n, ArensFort.basePoint)) (by fun_prop) h ?_
    exact fun n hn ↦ Or.inl ⟨hm, hn, rfl⟩
  · refine map_mem_closure (f := fun n ↦ (m, ArensFort.basePoint, n)) (by fun_prop) h ?_
    exact fun n hn ↦ Or.inl ⟨hm, rfl, hn⟩

/-- The common point lies in the closure of the lower layer. -/
theorem mem_closure : (ArensFort.basePoint, ArensFort.basePoint, ArensFort.basePoint) ∈
    closure (countableSets s none) :=
  map_mem_closure (f := fun m ↦ (m, ArensFort.basePoint, ArensFort.basePoint)) (by fun_prop)
    ArensFort.basePoint_mem_closure_compl fun _ hm ↦ ⟨hm, rfl, rfl⟩

private instance : TotallySeparatedSpace ArensFort := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  by_cases hx : x = ArensFort.basePoint
  · have hy : y ≠ ArensFort.basePoint := fun hy ↦ hxy (hx.trans hy.symm)
    exact ⟨{y}ᶜ, IsClopen.compl ⟨isClosed_singleton, ArensFort.isOpen_singleton_of_ne hy⟩, hxy,
      fun h ↦ h rfl⟩
  · exact ⟨{x}, ⟨isClosed_singleton, ArensFort.isOpen_singleton_of_ne hx⟩, rfl, hxy.symm⟩

private instance : SequentiallyDiscreteSpace ArensFort := by
  refine ⟨fun u x hu ↦ ?_⟩
  by_cases hx : x = ArensFort.basePoint
  · by_contra h
    obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop (not_eventually.1 h)
    exact ArensFort.not_tendsto_basePoint (x := u ∘ φ) (fun k ↦ hx ▸ hne k)
      (hx ▸ hu.comp hφ.tendsto_atTop)
  · exact hu.eventually ((ArensFort.isOpen_singleton_of_ne hx).mem_nhds rfl)

private instance : SequentiallyDiscreteSpace (ArensFort × ArensFort × ArensFort) :=
  prod_sequentiallyDiscreteSpace_iff.2 ⟨inferInstance,
    prod_sequentiallyDiscreteSpace_iff.2 ⟨inferInstance, inferInstance⟩⟩

private instance : ScatteredSpace (ArensFort × ArensFort × ArensFort) :=
  have := ArensFort.scatteredSpace
  inferInstance

instance : Nonempty (CountableSpace s) := ⟨⟨_, some false, Or.inr rfl⟩⟩

/-- Every pair other than `(0, 0)` gives a point different from the base point. -/
private theorem symm_ne {q : ℕ × ℕ} (hq : q ≠ (0, 0)) :
    ArensFort.equivProd.symm q ≠ ArensFort.basePoint :=
  fun h ↦ hq (ArensFort.equivProd.symm.injective h)

instance : Nontrivial (CountableSpace s) :=
  ⟨⟨_, some false, Or.inr rfl⟩, ⟨(ArensFort.equivProd.symm (0, 1), ArensFort.basePoint,
    ArensFort.basePoint), none, ⟨symm_ne (by simp), rfl, rfl⟩⟩,
    fun h ↦ by simpa using congrArg layer h⟩

instance : T2Space (CountableSpace s) := t2Space disjoint_sets

instance : TotallyDisconnectedSpace (CountableSpace s) := totallyDisconnectedSpace disjoint_sets

instance : SemiregularSpace (CountableSpace s) := semiregularSpace subset_closure

/-- The space is not regular. -/
theorem not_regularSpace : ¬RegularSpace (CountableSpace s) :=
  ThreeLayers.not_regularSpace (b := false) (Or.inr rfl) mem_closure (subset_closure false)

instance : ScatteredSpace (CountableSpace s) := scatteredSpace disjoint_sets

instance : SequentiallyDiscreteSpace (CountableSpace s) := sequentiallyDiscreteSpace disjoint_sets

instance : TotallySeparatedSpace (CountableSpace false) := by
  refine totallySeparatedSpace disjoint_sets (disjoint_left.2 fun x hx hx' ↦ ?_)
  rcases hx' with hx' | ⟨h, -⟩
  · rcases hx with hx | rfl
    · exact hx.2.1 hx'.2.1
    · exact hx'.1 rfl
  · simp at h

/-- Two points of the second space do not have disjoint closed neighbourhoods. -/
theorem not_t25Space : ¬T25Space (CountableSpace true) :=
  ThreeLayers.not_t25Space (fun b ↦ by cases b; exacts [Or.inr rfl, Or.inr ⟨rfl, rfl⟩]) mem_closure
    subset_closure

/-- The space is not pseudocompact: an upper layer contains an infinite closed set of isolated
points. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace (CountableSpace s) := by
  let c : ArensFort := ArensFort.equivProd.symm (0, 1)
  have hc : c ≠ ArensFort.basePoint := symm_ne (by simp)
  have hO : IsOpen {c} := ArensFort.isOpen_singleton_of_ne hc
  let S : Set (CountableSpace s) := base ⁻¹' {x | x.2.1 = c}
  have hS {x : CountableSpace s} (hx : x ∈ S) : x.base.1 ≠ ArensFort.basePoint ∧
      x.base.2.2 = ArensFort.basePoint ∧ x.layer = some false := by
    obtain ⟨⟨m, n, k⟩, _ | _ | _, hz⟩ := x <;> obtain rfl : n = c := hx
    · exact absurd hz.2.1 hc
    · rcases hz with hz | hz
      · exact ⟨hz.1, hz.2.2, rfl⟩
      · exact absurd (congrArg (fun x ↦ x.2.1) hz) hc
    · rcases hz with hz | ⟨-, hz⟩
      · exact absurd hz.2.1 hc
      · exact absurd (congrArg (fun x ↦ x.2.1) hz) hc
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton (s := S) ?_
    ((isClosed_singleton (x := c)).preimage (by fun_prop : Continuous fun x : _ × _ × _ ↦ x.2.1)
      |>.preimage continuous_base) fun x hx ↦ ?_
  · refine (infinite_range_of_injective (f := fun n : ℕ ↦ (⟨(ArensFort.equivProd.symm (n + 1, 0), c,
      ArensFort.basePoint), some false, Or.inl ⟨symm_ne (by simp), hc, rfl⟩⟩ : CountableSpace s))
      fun m n h ↦ ?_).mono ?_
    · simpa using ArensFort.equivProd.symm.injective (congrArg (fun x ↦ x.base.1) h)
    · rintro _ ⟨n, rfl⟩
      exact rfl
  · obtain ⟨h1, h2, h3⟩ := hS hx
    convert isOpen_over (F := countableSets s)
      ((ArensFort.isOpen_singleton_of_ne h1).prod (hO.prod isOpen_univ)) (some false) using 1
    ext y
    refine ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
    · obtain rfl : y = x := hy
      exact ⟨⟨rfl, hx, trivial⟩, Or.inr h3⟩
    obtain ⟨h4, h5, h6⟩ := hS (x := y) hy.1.2.1
    exact ThreeLayers.ext (Prod.ext hy.1.1 (Prod.ext (hy.1.2.1.trans (Eq.symm hx))
      (h5.trans h2.symm))) (h6.trans h3.symm)

end CountableSpace

/-! ### The countably compact space -/

open NovakSpace NovakAccumulation

/-- The principal ultrafilters are isolated. -/
private theorem isOpen_pure (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
  have h : ({pure n} : Set (Ultrafilter ℕ)) = {u | {n} ∈ u} := by
    ext u
    refine ⟨fun h ↦ h ▸ rfl, fun h ↦ ?_⟩
    obtain ⟨m, hm, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) h
    exact congrArg pure hm
  exact h ▸ ultrafilter_isOpen_basic _

open StoneCechNaturals in
/-- A countably compact set that contains the principal ultrafilters has at least `𝔠` points. -/
theorem le_mk_of_principals_subset {T : Set (Ultrafilter ℕ)} (hT : IsCountablyCompact T)
    (h : principals ⊆ T) : 𝔠 ≤ #T := by
  have key (f : ℕ → Bool) : ∃ x ∈ T, MapClusterPt x atTop
      fun n ↦ (pure (branchCode f n) : Ultrafilter ℕ) :=
    isCountablyCompact_iff_seq_clusterPt.1 hT _ (.of_forall fun n ↦ h (mem_range_self _))
  choose x hxT hx using key
  have h1 (f : ℕ → Bool) : range (branchCode f) ∈ x f :=
    closure_minimal (s := range fun n ↦ (pure (branchCode f n) : Ultrafilter ℕ))
      (t := {u | range (branchCode f) ∈ u})
      (range_subset_iff.2 fun n ↦ mem_range_self n) (ultrafilter_isClosed_basic _)
      (mem_closure_iff_nhds.2 fun U hU ↦ by
        obtain ⟨n, hn⟩ := ((hx f).frequently hU).exists
        exact ⟨_, hn, mem_range_self n⟩)
  have h2 (f : ℕ → Bool) {A : Set ℕ} (hA : A.Finite) : A ∉ x f := fun hm ↦ by
    have := (hx f).frequently ((ultrafilter_isOpen_basic A).mem_nhds hm)
    exact this ((hA.preimage (branchCode_injective f).injOn).eventually_cofinite_notMem.filter_mono
      Nat.cofinite_eq_atTop.ge)
  have hinj : Function.Injective fun f ↦ (⟨x f, hxT f⟩ : T) := fun f g hfg ↦ by
    by_contra hne
    have hfg : x f = x g := congrArg Subtype.val hfg
    exact h2 g (finite_range_branchCode_inter hne) (inter_mem (hfg ▸ h1 f) (h1 g))
  simpa using mk_le_of_injective hinj

/-- There are disjoint countably compact sets of ultrafilters with at most `𝔠` points such that the
first one contains the principal ultrafilters and a point in the closure of the second one. -/
theorem exists_sets : ∃ T S : Set (Ultrafilter ℕ), IsCountablyCompact T ∧ IsCountablyCompact S ∧
    #T ≤ 𝔠 ∧ #S ≤ 𝔠 ∧ principals ⊆ T ∧ Disjoint T S ∧ ∃ t ∈ T, t ∈ closure S := by
  have hc : IsCountablyCompact (conjugate ∩ principalsᶜ) :=
    isCountablyCompact_conjugate.inter_right isOpen_principals.isClosed_compl
  have hinf : (conjugate ∩ principalsᶜ).Infinite := by
    have h : selected.Infinite := infinite_coe_iff.1 (Cardinal.infinite_iff.2
      (cardinal_selected ▸ aleph0_lt_kappa.le))
    refine (h.image NovakInvolution.extension_involutive.injective.injOn).mono ?_
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨mem_image_of_mem _ (Or.inr hp), fun h ↦ disjoint_left.1 selected_disjoint_principals hp
      ((extension_mem_principals_iff p).1 h)⟩
  let e := hinf.natEmbedding
  obtain ⟨S, hCS, hS, hSc, hS𝔠⟩ := exists_isCountablyCompact_mk_le hc
    (countable_range fun n ↦ (e n : Ultrafilter ℕ)) (range_subset_iff.2 fun n ↦ (e n).property)
  obtain ⟨t, ht, htc, -⟩ := meets_accumulation ⟨range fun n ↦ (e n : Ultrafilter ℕ),
    countable_range _, infinite_range_of_injective (Subtype.val_injective.comp e.injective)⟩
  obtain ⟨T, hCT, hT, hTc, hT𝔠⟩ := exists_isCountablyCompact_mk_le isCountablyCompact_underlying
    (principals_countable.insert t) (insert_subset (Or.inr ht) subset_union_left)
  refine ⟨T, S, hTc, hSc, hT𝔠, hS𝔠, (subset_insert _ _).trans hCT, ?_, t, hCT (mem_insert _ _),
    closure_mono hCS htc⟩
  refine disjoint_left.2 fun x hx hx' ↦ (hS hx').2 ?_
  exact underlying_inter_conjugate ▸ ⟨hT hx, (hS hx').1⟩

/-- The layers of the countably compact space. The upper layers are equal. -/
def ultrafilterSets : Option Bool → Set (Ultrafilter ℕ)
  | none => exists_sets.choose_spec.choose
  | some _ => exists_sets.choose

/-- The countably compact space with three layers. -/
abbrev UltrafilterSpace := ThreeLayers ultrafilterSets

namespace UltrafilterSpace

/-- The properties of the layers. -/
private theorem sets : IsCountablyCompact (ultrafilterSets (some false)) ∧
    IsCountablyCompact (ultrafilterSets none) ∧ #(ultrafilterSets (some false)) ≤ 𝔠 ∧
    #(ultrafilterSets none) ≤ 𝔠 ∧ principals ⊆ ultrafilterSets (some false) ∧
    Disjoint (ultrafilterSets (some false)) (ultrafilterSets none) ∧
    ∃ t ∈ ultrafilterSets (some false), t ∈ closure (ultrafilterSets none) :=
  exists_sets.choose_spec.choose_spec

/-- The upper layers are disjoint from the lower layer. -/
private theorem disjoint_sets (b : Bool) :
    Disjoint (ultrafilterSets (some b)) (ultrafilterSets none) :=
  sets.2.2.2.2.2.1

/-- The principal ultrafilters are dense. -/
private theorem subset_closure (A : Set (Ultrafilter ℕ)) : A ⊆ closure principals := fun x _ ↦
  denseRange_pure x

/-- The lower layer lies in the closure of both upper layers. -/
private theorem lower_subset (b : Bool) :
    ultrafilterSets none ⊆ closure (ultrafilterSets (some b)) :=
  (subset_closure _).trans (closure_mono sets.2.2.2.2.1)

instance : Nonempty UltrafilterSpace := ⟨⟨pure 0, some false, sets.2.2.2.2.1 (mem_range_self 0)⟩⟩

instance : Nontrivial UltrafilterSpace :=
  ⟨⟨pure 0, some false, sets.2.2.2.2.1 (mem_range_self 0)⟩,
    ⟨pure 0, some true, sets.2.2.2.2.1 (mem_range_self 0)⟩, fun h ↦ by simpa using congrArg layer h⟩

instance : T2Space UltrafilterSpace := t2Space disjoint_sets

private instance : TotallyDisconnectedSpace (Ultrafilter ℕ) := inferInstance

instance : TotallyDisconnectedSpace UltrafilterSpace := totallyDisconnectedSpace disjoint_sets

instance : SemiregularSpace UltrafilterSpace := semiregularSpace lower_subset

/-- Two points do not have disjoint closed neighbourhoods. -/
theorem not_t25Space : ¬T25Space UltrafilterSpace := by
  obtain ⟨t, ht, htc⟩ := sets.2.2.2.2.2.2
  exact ThreeLayers.not_t25Space (fun _ ↦ ht) htc lower_subset

instance : CountablyCompactSpace UltrafilterSpace :=
  countablyCompactSpace fun i ↦ by
    cases i with
    | none => exact sets.2.1
    | some _ => exact sets.1

instance : SeparableSpace UltrafilterSpace :=
  separableSpace principals_countable (fun _ ↦ sets.2.2.2.2.1) fun _ ↦ subset_closure _

instance : SequentiallyDiscreteSpace UltrafilterSpace :=
  have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  sequentiallyDiscreteSpace disjoint_sets

instance : HasIsolatedPoint UltrafilterSpace :=
  hasIsolatedPoint (z := pure 0) (b := false) (isOpen_pure 0)
    (sets.2.2.2.2.1 (mem_range_self 0))

/-- The layers have at most as many points as the continuum. -/
private theorem mk_sets_le (i : Option Bool) : #(ultrafilterSets i) ≤ 𝔠 := by
  cases i with
  | none => exact sets.2.2.2.1
  | some _ => exact sets.2.2.1

/-- Compact subsets are finite: their images are closed sets of ultrafilters with at most `𝔠`
points. -/
instance : AnticompactSpace UltrafilterSpace := by
  refine ⟨fun K hK ↦ ?_⟩
  have hf : (base '' K).Finite := by
    by_contra hi
    have h1 := NovakDisjointSupports.cardinal_infinite_closed
      (hK.image continuous_base).isClosed hi
    have h2 : #(⋃ i, ultrafilterSets i : Set (Ultrafilter ℕ)) ≤ 𝔠 :=
      (mk_iUnion_le_sum_mk.trans (sum_le_sum _ (fun _ ↦ 𝔠) mk_sets_le)).trans (by
        rw [sum_const, lift_id, lift_id]
        exact mul_le_of_le aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum) le_rfl)
    have h3 : base '' K ⊆ ⋃ i, ultrafilterSets i := by
      rintro _ ⟨x, -, rfl⟩
      exact mem_iUnion.2 ⟨_, x.mem⟩
    exact ((h1.symm.trans_le (mk_le_mk_of_subset h3)).trans h2).not_gt (cantor 𝔠)
  refine Finite.of_finite_image (f := fun x ↦ (x.base, x.layer))
    ((hf.prod (finite_univ (α := Option Bool))).subset ?_) fun x _ y _ h ↦
      ThreeLayers.ext (congrArg Prod.fst h) (congrArg Prod.snd h)
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨mem_image_of_mem _ hx, mem_univ _⟩

/-- The space is not scattered: otherwise an upper layer would be sequentially compact. -/
theorem not_scatteredSpace : ¬ScatteredSpace UltrafilterSpace := by
  intro h
  let T := ultrafilterSets (some false)
  have : CountablyCompactSpace T := isCountablyCompact_iff_countablyCompactSpace.1 sets.1
  have : ScatteredSpace T := by
    refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
    obtain ⟨_, ⟨x, hx, rfl⟩, U, hU, h⟩ := scatteredSpace_iff_exists_isolated.1 h _
      (hs.image (incl ultrafilterSets (some false)))
    refine ⟨x, hx, _, (continuous_incl _).continuousAt.preimage_mem_nhds hU, fun y hy ↦ ?_⟩
    exact Subtype.ext (congrArg base (h ⟨hy.1, mem_image_of_mem _ hy.2⟩))
  have : SeqCompactSpace T := seqCompact_regular_scattered
  have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq
    fun n ↦ (⟨pure n, sets.2.2.2.2.1 (mem_range_self n)⟩ : T)
  have h1 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    ((continuous_subtypeVal.tendsto x).comp hx)
  obtain ⟨n, hn⟩ := eventually_atTop.1 h1
  exact hφ.injective.ne n.lt_succ_self.ne (Ultrafilter.pure_injective
    ((hn n le_rfl).trans (hn _ n.le_succ).symm))

/-- The space has as many points as the continuum. -/
theorem mk_eq : #UltrafilterSpace = 𝔠 := by
  refine le_antisymm ?_ ((le_mk_of_principals_subset sets.1 sets.2.2.2.2.1).trans
    (mk_le_of_injective (f := incl ultrafilterSets (some false)) fun x y h ↦
      Subtype.ext (congrArg base h)))
  refine (mk_le_of_surjective (f := fun x : Σ i, ultrafilterSets i ↦ incl ultrafilterSets x.1 x.2)
    fun x ↦ ⟨⟨x.layer, x.base, x.mem⟩, rfl⟩).trans ?_
  rw [mk_sigma]
  refine (sum_le_sum _ (fun _ ↦ 𝔠) mk_sets_le).trans ?_
  rw [sum_const, lift_id, lift_id]
  exact mul_le_of_le aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum) le_rfl

end UltrafilterSpace

end TopologyByExample.ThreeLayers
