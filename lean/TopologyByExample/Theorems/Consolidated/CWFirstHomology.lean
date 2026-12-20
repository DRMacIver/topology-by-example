/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import Mathlib.Topology.Algebra.Order.Floor
public import TopologyByExample.Slices.FiniteT0.BundlePart02
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.SparseTwin017
public import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.CWFirstHomology`

Consolidated from 11 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CWFirstHomology/LocalLoops.lean
section _Consolidated_001

/-!
# Semilocal simple connectivity of compact CW-complexes

A loop in a small enough open neighbourhood of any point contracts in the whole space.
Peel off a cell of maximal dimension. In its interior we use the contraction of the
open cell. Away from its centre, the punctured space is homotopy equivalent to the
previous subcomplex. Homotopy equivalences reflect null-homotopy of based loops, so
we can pull back the neighbourhoods from the previous step.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

open CWComplexes

universe u v

/-- Semilocal simple connectivity with the basepoint of the loop free to vary in the
chosen neighbourhood. -/
private def SmallLoops (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
    ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → Path.Homotopic γ (Path.refl y)

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private theorem of_equiv (e : ContinuousMap.HomotopyEquiv X Y) (h : SmallLoops Y) :
    SmallLoops X := by
  intro x
  obtain ⟨U, ho, hx, hU⟩ := h (e x)
  refine ⟨e ⁻¹' U, ho.preimage e.continuous, hx, fun y γ hγ ↦ ?_⟩
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  apply Path.Homotopic.Quotient.eq.mp
  apply E.fullyFaithfulFunctor.map_injective
    (X := FundamentalGroupoid.mk y) (Y := FundamentalGroupoid.mk y)
  exact Path.Homotopic.Quotient.eq.mpr (hU _ (γ.map e.continuous) hγ)

private theorem of_open {A : Set X} (ho : IsOpen A) (h : SmallLoops A)
    {x : X} (hx : x ∈ A) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → Path.Homotopic γ (Path.refl y) := by
  obtain ⟨U, hU, hxU, hl⟩ := h ⟨x, hx⟩
  refine ⟨Subtype.val '' U, ho.isOpenMap_subtypeVal _ hU,
    ⟨⟨x, hx⟩, hxU, rfl⟩, fun y γ hγ ↦ ?_⟩
  have hm (t : I) : γ t ∈ A := by
    obtain ⟨a, _, ha⟩ := hγ t
    exact ha ▸ a.property
  let y' : A := ⟨y, γ.source ▸ hm 0⟩
  let δ : Path y' y' := ⟨⟨fun t ↦ ⟨γ t, hm t⟩, γ.continuous.subtype_mk _⟩,
    Subtype.ext γ.source, Subtype.ext γ.target⟩
  have hd (t : I) : δ t ∈ U := by
    obtain ⟨a, ha, he⟩ := hγ t
    exact (show a = δ t from Subtype.ext he) ▸ ha
  exact (hl y' δ hd).map ⟨Subtype.val, continuous_subtypeVal⟩

private theorem of_attachment [T2Space X] {A : Set X} {d : ℕ} (ca : CellAttach X A d)
    (h : SmallLoops A) : SmallLoops X := by
  intro x
  by_cases hx : x ∈ A
  · cases d with
    | zero =>
      have ho : IsOpen A := isClosed_compl_iff.mp (by
        rw [ca.compl_eq_singleton_zero]
        exact isClosed_singleton)
      exact of_open ho h hx
    | succ k =>
      have hx' : x ∈ ({ca.center}ᶜ : Set X) :=
        fun he ↦ ca.center_mem_compl ((mem_singleton_iff.mp he) ▸ hx)
      exact of_open isClosed_singleton.isOpen_compl (of_equiv ca.puncturedHomotopyEquiv h) hx'
  · have := ca.openCell_contractible
    exact of_open ca.isClosed_A.isOpen_compl
      (fun _ ↦ ⟨univ, isOpen_univ, trivial, fun _ γ _ ↦
        SimplyConnectedSpace.paths_homotopic γ _⟩) hx

/-- Every point in a compact CW-complex has an open neighbourhood in which all loops
are null-homotopic in the ambient complex, relative to their endpoints. -/
theorem small_loops [h : CWComplexSpace X] [CompactSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → Path.Homotopic γ (Path.refl y) := by
  classical
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  have : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, hCW.cell n)
  let cells (S : Finset (Σ n, hCW.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux (S : Finset (Σ n, hCW.cell n)) (hc : IsClosed (cells S)) :
      SmallLoops (cells S) := by
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      rcases S.eq_empty_or_nonempty with rfl | hn
      · rintro ⟨z, hz⟩
        simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, mem_empty_iff_false,
            cells] at hz
      obtain ⟨c, hm, _, hc', ⟨ca⟩⟩ := cw_peel_max_cell S hn hc
      have hs : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ he _ hz ↦ mem_biUnion (Finset.mem_of_mem_erase he) hz
      exact of_attachment ca (of_equiv (subcomplexSubtypeHomeomorph hs).toHomotopyEquiv
        (ih (S.erase c) (Finset.erase_ssubset hm) hc'))
  have hall : cells Finset.univ = univ := by
    simp only [cells, Finset.mem_univ, iUnion_true]
    rw [iUnion_sigma]
    exact Topology.CWComplex.iUnion_openCell_eq_complex
  have ha := aux Finset.univ (by rw [hall]; exact isClosed_univ)
  rw [hall] at ha
  exact of_equiv (Homeomorph.Set.univ X).symm.toHomotopyEquiv ha x

end TopologyByExample.CWFirstHomology

end
end _Consolidated_001

-- Source: CWFirstHomology/Overlap.lean
section _Consolidated_002

/-!
# Retraction onto a circle from a disconnected overlap

Suppose two points can be joined by paths in each member of a two-set open cover,
but no such path lies in the overlap. From these paths we extract two arcs meeting
only at their endpoints, which lie in different path components of the overlap.

To get a retraction onto their union, take a closed shrinking of the cover containing
the two arcs on their respective sides. On its overlap use the path components of the
original overlap to separate the endpoints by a function with values zero and one.
Extending this function and taking opposite angles on the two sides gives a circle
coordinate. A real-valued correction on the two arcs vanishes at the endpoints, so
Tietze extension adjusts the coordinate to the standard parametrization of the loop.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

universe u

section

variable {X : Type u} [TopologicalSpace X]

/-- The complement of a path component relative to an open set is open. -/
theorem open_diff_component [LocallyPathConnectedSpace X] {U : Set X}
    (hU : IsOpen U) (x : X) : IsOpen (U \ pathComponentIn U x) := by
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦
    Filter.mem_of_superset ((hU.pathComponentIn y).mem_nhds (mem_pathComponentIn_self hy.1)) ?_
  intro z hz
  exact ⟨pathComponentIn_subset hz, fun h ↦ hy.2 (JoinedIn.trans h (JoinedIn.symm hz))⟩

/-- The path intersection condition for two-set open covers. -/
def PathOverlap (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ {U V : Set X}, IsOpen U → IsOpen V → U ∪ V = univ →
    ∀ {x y : X}, JoinedIn U x y → JoinedIn V x y → JoinedIn (U ∩ V) x y

end

variable {X : Type*} [TopologicalSpace X] [T2Space X] {x y : X} {U V : Set X}

/-- Trim two paths to arcs whose common endpoints remain separated by the given
partition of the overlap. -/
private theorem extract_arcs {C D : Set X} (hc : IsOpen C) (hd : IsOpen D)
    (hcd : Disjoint C D) (hsub : U ∩ V ⊆ C ∪ D)
    (hx : x ∈ C) (hy : y ∈ D) (p : JoinedIn U x y) (q : JoinedIn V x y) :
    ∃ a ∈ C, ∃ b ∈ D, ∃ α β : Path a b, Function.Injective α ∧ Function.Injective β ∧
      range α ⊆ U ∧ range β ⊆ V ∧ range α ∩ range β ⊆ {a, b} := by
  obtain ⟨u, hu⟩ := p
  obtain ⟨v, hv⟩ := q
  let K := range v
  have hK : IsClosed K := (isCompact_range v.continuous).isClosed
  have huv (t : I) (ht : u t ∈ K) : u t ∈ C ∪ D :=
    hsub ⟨hu t, range_subset_iff.mpr hv ht⟩
  obtain ⟨s, hs, hsmin⟩ := ((hK.sdiff hc).preimage u.continuous).isCompact.exists_isLeast
    ⟨1, by
      rw [mem_preimage, u.target]
      exact ⟨v.target_mem_range, disjoint_right.mp hcd hy⟩⟩
  have hsD : u s ∈ D := (huv s hs.1).resolve_left hs.2
  obtain ⟨t, ⟨ht, hts⟩, htmax⟩ :=
    (((hK.sdiff hd).preimage u.continuous).inter (isClosed_Iic (a := s))).isCompact
      |>.exists_isGreatest
      ⟨0, ⟨by
        rw [mem_preimage, u.source]
        exact ⟨v.source_mem_range, disjoint_left.mp hcd hx⟩, show (0 : I) ≤ s from s.property.1⟩⟩
  have htC : u t ∈ C := (huv t ht.1).resolve_right ht.2
  have hne : u t ≠ u s := fun e ↦ hs.2 (e ▸ htC)
  obtain ⟨α, hα, hα'⟩ := PathLoopErasure.path_contains_injective (u.subpath t s) hne
  rw [Path.range_subpath_of_le u t s hts] at hα'
  obtain ⟨i, hi⟩ := ht.1
  obtain ⟨j, hj⟩ := hs.1
  obtain ⟨β, hβ, hβ'⟩ := PathLoopErasure.path_contains_injective
    ((v.subpath i j).cast hi.symm hj.symm) hne
  have hβK : range β ⊆ K := by
    intro z hz
    obtain ⟨r, rfl⟩ := hβ' hz
    exact ⟨Set.Icc.convexComb i j r, rfl⟩
  refine ⟨u t, htC, u s, hsD, α, β, hα, hβ, hα'.trans ?_,
    hβK.trans (range_subset_iff.mpr hv), ?_⟩
  · rintro _ ⟨r, _, rfl⟩
    exact hu r
  · rintro z ⟨hzα, hzβ⟩
    obtain ⟨r, ⟨htr, hrs⟩, rfl⟩ := hα' hzα
    have hr := hβK hzβ
    rcases huv r hr with hrC | hrD
    · exact Or.inl (congrArg u (le_antisymm
        (htmax ⟨⟨hr, disjoint_left.mp hcd hrC⟩, hrs⟩) htr))
    · exact Or.inr (congrArg u (le_antisymm hrs (hsmin ⟨hr, disjoint_right.mp hcd hrD⟩)))

variable [NormalSpace X]

omit [T2Space X] in
/-- Extend prescribed values on two closed sets when they agree on their intersection. -/
private theorem extend_pair {A B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (f g : C(X, ℝ)) (he : EqOn f g (A ∩ B)) :
    ∃ h : C(X, ℝ), EqOn h f A ∧ EqOn h g B := by
  classical
  let k : X → ℝ := fun z ↦ if z ∈ A then f z else g z
  have hkA : EqOn k f A := fun _ hz ↦ ite_eq_left hz
  have hkB : EqOn k g B := by
    intro z hz
    by_cases ha' : z ∈ A
    · exact (hkA ha').trans (he ⟨ha', hz⟩)
    · exact ite_eq_right ha'
  have hk : ContinuousOn k (A ∪ B) :=
    (f.continuous.continuousOn.congr hkA).union_of_isClosed
      (g.continuous.continuousOn.congr hkB) ha hb
  obtain ⟨h, hh⟩ := ContinuousMap.exists_restrict_eq (ha.union hb)
    ⟨_, continuousOn_iff_continuous_domRestrict.mp hk⟩
  have heq : EqOn h k (A ∪ B) := fun z hz ↦ DFunLike.congr_fun hh ⟨z, hz⟩
  exact ⟨h, fun _ hz ↦ (heq (.inl hz)).trans (hkA hz),
    fun _ hz ↦ (heq (.inr hz)).trans (hkB hz)⟩

/-- A correction to opposite angular coordinates on two arcs. -/
private theorem exists_correction (α β : Path x y)
    (hα : Function.Injective α) (hβ : Function.Injective β)
    (hs : range α ∩ range β ⊆ {x, y}) (f : C(X, ℝ)) (hx : f x = 0) (hy : f y = 1) :
    ∃ h : C(X, ℝ), (∀ t, h (α t) = t.val - f (α t)) ∧
      (∀ t, h (β t) = f (β t) - t.val) := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' (α.continuous.isClosedEmbedding hα)
    ⟨fun t ↦ t.val - f (α t), continuous_subtypeVal.sub (f.continuous.comp α.continuous)⟩
  obtain ⟨k, hk⟩ := ContinuousMap.exists_extension' (β.continuous.isClosedEmbedding hβ)
    ⟨fun t ↦ f (β t) - t.val, (f.continuous.comp β.continuous).sub continuous_subtypeVal⟩
  have ha (t : I) : g (α t) = t.val - f (α t) := congr_fun hg t
  have hb (t : I) : k (β t) = f (β t) - t.val := congr_fun hk t
  have he : EqOn g k (range α ∩ range β) := by
    intro z hz
    rcases hs hz with rfl | hz'
    · simpa [hx] using (ha 0).trans (by simpa [hx] using (hb 0).symm)
    · rw [mem_singleton_iff] at hz'
      subst z
      simpa [hy] using (ha 1).trans (by simpa [hy] using (hb 1).symm)
  obtain ⟨h, ha', hb'⟩ := extend_pair (isCompact_range α.continuous).isClosed
    (isCompact_range β.continuous).isClosed g k he
  exact ⟨h, fun t ↦ (ha' (mem_range_self t)).trans (ha t),
    fun t ↦ (hb' (mem_range_self t)).trans (hb t)⟩

omit [T2Space X] [NormalSpace X] in
/-- Parametrize a loop by the circle when its two arcs already carry complementary
coordinates of period two. -/
private theorem of_coordinate (α β : Path x y) (r : C(X, AddCircle (2 : ℝ)))
    (hα : ∀ t, r (α t) = ↑t.val) (hβ : ∀ t, r (β t) = ↑(2 - t.val)) :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  let : Fact ((0 : ℝ) < 2) := ⟨by norm_num⟩
  let l : C(AddCircle (2 : ℝ), X) :=
    ⟨AddCircle.liftIco 2 0 (twoArcLoop α β),
      AddCircle.liftIco_zero_continuous (twoArcLoop_ends α β)
        (continuous_twoArcLoop α β).continuousOn⟩
  have hl (z : AddCircle (2 : ℝ)) : r (l z) = z := by
    let t := AddCircle.equivIco (2 : ℝ) 0 z
    have ht : t.val ∈ Ico (0 : ℝ) 2 := by simpa only [zero_add] using t.property
    have hz : (↑t.val : AddCircle (2 : ℝ)) = z := AddCircle.coe_equivIco
    change r (twoArcLoop α β t.val) = z
    unfold twoArcLoop
    split_ifs with h
    · rw [α.extend_apply ⟨ht.1, h⟩, hα]
      exact hz
    · rw [β.extend_apply ⟨by linarith [ht.2], by linarith⟩, hβ]
      change (↑(2 - (2 - t.val)) : AddCircle (2 : ℝ)) = z
      rwa [sub_sub_cancel]
  let e := AddCircle.homeomorphCircle (by norm_num : (2 : ℝ) ≠ 0)
  refine ⟨l.comp e.symm.toContinuousMap, e.toContinuousMap.comp r, fun z ↦ ?_⟩
  exact (congrArg e (hl (e.symm z))).trans (e.apply_symm_apply z)

/-- Glue opposite semicircle coordinates on a closed cover and apply a common correction
so that the selected loop is fixed pointwise. -/
private theorem circle_of_two_arcs {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∪ B = univ) (α β : Path x y)
    (hα : Function.Injective α) (hβ : Function.Injective β)
    (hs : range α ∩ range β ⊆ {x, y}) (ha : range α ⊆ A) (hb : range β ⊆ B)
    (f : C(X, ℝ)) (hx : f x = 0) (hy : f y = 1)
    (hf : ∀ z ∈ A ∩ B, f z = 0 ∨ f z = 1) :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  classical
  obtain ⟨g, hg, hg'⟩ := exists_correction α β hα hβ hs f hx hy
  let r₁ : X → AddCircle (2 : ℝ) := fun z ↦ ↑(f z + g z)
  let r₂ : X → AddCircle (2 : ℝ) := fun z ↦ ↑(2 - f z + g z)
  have hr₁ : Continuous r₁ :=
    (AddCircle.continuous_mk' (2 : ℝ)).comp (f.continuous.add g.continuous)
  have hr₂ : Continuous r₂ :=
    (AddCircle.continuous_mk' (2 : ℝ)).comp
      ((continuous_const.sub f.continuous).add g.continuous)
  let r := fun z ↦ if z ∈ A then r₁ z else r₂ z
  have h1 : EqOn r r₁ A := fun _ hz ↦ ite_eq_left hz
  have h2 : EqOn r r₂ B := by
    intro z hz
    by_cases hz' : z ∈ A
    · rw [h1 hz']
      dsimp only [r₁, r₂]
      rcases hf z ⟨hz', hz⟩ with h | h
      · rw [h, zero_add, sub_zero, AddCircle.coe_add, AddCircle.coe_period, zero_add]
      · rw [h, show (2 : ℝ) - 1 = 1 by norm_num]
    · exact ite_eq_right hz'
  have hr : Continuous r := by
    rw [← continuousOn_univ, ← hAB]
    exact (hr₁.continuousOn.congr h1).union_of_isClosed (hr₂.continuousOn.congr h2) hA hB
  refine of_coordinate α β ⟨r, hr⟩ (fun t ↦ ?_) (fun t ↦ ?_)
  · change r (α t) = _
    rw [h1 (ha (mem_range_self t))]
    dsimp only [r₁]
    rw [hg, add_sub_cancel]
  · change r (β t) = _
    rw [h2 (hb (mem_range_self t))]
    dsimp only [r₂]
    rw [hg', sub_add_sub_cancel]

/-- If two points are joined in each member of a two-set open cover but not in the
intersection, the space retracts onto a copy of the circle. -/
theorem circle_retract_of_not_joinedIn_inter [LocallyPathConnectedSpace X]
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    (p : JoinedIn U x y) (q : JoinedIn V x y) (h : ¬ JoinedIn (U ∩ V) x y) :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  classical
  let C := pathComponentIn (U ∩ V) x
  let D := (U ∩ V) \ C
  have hc : IsOpen C := (hU.inter hV).pathComponentIn x
  have hd : IsOpen D := open_diff_component (hU.inter hV) x
  have hcd : Disjoint C D := disjoint_sdiff_self_right
  have hsub : U ∩ V ⊆ C ∪ D := fun z hz ↦ by
    by_cases hz' : z ∈ C
    · exact .inl hz'
    · exact .inr ⟨hz, hz'⟩
  have hx : x ∈ C := mem_pathComponentIn_self ⟨p.source_mem, q.source_mem⟩
  have hy : y ∈ D := ⟨⟨p.target_mem, q.target_mem⟩, h⟩
  obtain ⟨a, ha, b, hb, α, β, hi, hj, hα, hβ, hs⟩ := extract_arcs hc hd hcd hsub hx hy p q
  obtain ⟨W, ho, hw, hw'⟩ := normal_exists_closure_subset hV.isClosed_compl hU
    (by intro z hz; exact (show z ∈ U ∪ V by rw [hUV]; trivial).resolve_right hz)
  let A := closure W ∪ range α
  let B := Wᶜ ∪ range β
  have hA : IsClosed A := isClosed_closure.union (isCompact_range α.continuous).isClosed
  have hB : IsClosed B := ho.isClosed_compl.union (isCompact_range β.continuous).isClosed
  have hAB : A ∪ B = univ := by
    apply eq_univ_of_forall
    intro z
    by_cases hz : z ∈ W
    · exact .inl (.inl (subset_closure hz))
    · exact .inr (.inl hz)
  have hmem : A ∩ B ⊆ C ∪ D := by
    rintro z ⟨h₁, h₂⟩
    exact hsub ⟨h₁.elim (fun h ↦ hw' h) (fun h ↦ hα h),
      h₂.elim (fun h ↦ by_contra fun hn ↦ h (hw hn)) (fun h ↦ hβ h)⟩
  have hc₀ : IsClosed ((A ∩ B) \ D) := (hA.inter hB).sdiff hd
  have hc₁ : IsClosed ((A ∩ B) \ C) := (hA.inter hB).sdiff hc
  obtain ⟨f, hf₀, hf₁, -⟩ := exists_continuous_zero_one_of_isClosed hc₀ hc₁
    (disjoint_left.mpr fun _ hz hz' ↦ hz'.2 ((hmem hz.1).resolve_right hz.2))
  have hfa : f a = 0 :=
    hf₀ ⟨⟨.inr α.source_mem_range, .inr β.source_mem_range⟩, disjoint_left.mp hcd ha⟩
  have hfb : f b = 1 :=
    hf₁ ⟨⟨.inr α.target_mem_range, .inr β.target_mem_range⟩, disjoint_right.mp hcd hb⟩
  refine circle_of_two_arcs hA hB hAB α β hi hj hs subset_union_right subset_union_right f
    hfa hfb (fun z hz ↦ ?_)
  rcases hmem hz with hzc | hzd
  · exact .inl (hf₀ ⟨hz, disjoint_left.mp hcd hzc⟩)
  · exact .inr (hf₁ ⟨hz, disjoint_right.mp hcd hzd⟩)

/-- The circle retraction is incompatible with the fixed-point property. -/
theorem joinedIn_inter_of_cover [LocallyPathConnectedSpace X] [FixedPointProperty X]
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    (p : JoinedIn U x y) (q : JoinedIn V x y) : JoinedIn (U ∩ V) x y := by
  by_contra h
  obtain ⟨i, r, hr⟩ := circle_retract_of_not_joinedIn_inter hU hV hUV p q h
  obtain ⟨z, hz⟩ := FixedPointProperty.out (fun z ↦ i (-r z))
    (i.continuous.comp r.continuous.neg)
  have he : -r z = r z := (hr _).symm.trans (congrArg r hz)
  exact (r z).coe_ne_zero (neg_eq_self.mp (congrArg (fun t : Circle ↦ (t : ℂ)) he))

end TopologyByExample.CWFirstHomology

end
end _Consolidated_002

-- Source: CWFirstHomology/RationalBridge.lean
section _Consolidated_003

/-!
# Finite integral homology implies vanishing rational homology

After clearing denominators a rational cycle becomes integral. A further positive multiple
is then a boundary, so the original class vanishes over the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.CWFirstHomology

open CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem integral_multiple (n : ℕ) (z : ConcreteChain ℚ X n) :
    ∃ k : ℕ, k ≠ 0 ∧ ∃ w : ConcreteChain ℤ X n, castChainIntToRat n w = k • z := by
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨1, one_ne_zero, 0, by simp only [map_zero, nsmul_zero]⟩
  | single s q =>
    refine ⟨q.den, q.den_ne_zero, Finsupp.single s q.num, ?_⟩
    rw [castChainIntToRat_single, Finsupp.smul_single, nsmul_eq_mul, Rat.den_mul_eq_num]
  | add a b ha hb =>
    obtain ⟨k, hk, u, hu⟩ := ha
    obtain ⟨l, hl, v, hv⟩ := hb
    refine ⟨k * l, mul_ne_zero hk hl, l • u + k • v, ?_⟩
    rw [map_add, map_nsmul, hu, map_nsmul, hv, smul_add, smul_smul, smul_smul, Nat.mul_comm l]

private theorem rational_cycle_zero (m : ℕ) [Finite (SingularHomology ℤ X (m + 1))]
    (z : concreteZSucc ℚ X m) :
    (Submodule.Quotient.mk z : ConcreteHSucc ℚ X m) = 0 := by
  obtain ⟨k, hk, w, hw⟩ := integral_multiple (m + 1) z.val
  have hw' : w ∈ concreteZSucc ℤ X m := by
    apply LinearMap.mem_ker.mpr
    apply castChainIntToRat_injective m
    rw [← concreteBoundary_castChainIntToRat, hw, map_nsmul, LinearMap.mem_ker.mp z.property,
      smul_zero, map_zero]
  let c : ConcreteHSucc ℤ X m := Submodule.Quotient.mk ⟨w, hw'⟩
  have : Finite (ConcreteHSucc ℤ X m) :=
    Finite.of_equiv _ (singularHomologySuccEquivConcrete ℤ X m).toEquiv
  have hc := addOrderOf_nsmul_eq_zero c
  unfold c at hc
  rw [← Submodule.Quotient.mk_smul, ← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff] at hc
  change addOrderOf c • w - 0 ∈ LinearMap.range (concreteBoundary ℤ X (m + 1)) at hc
  rw [sub_zero] at hc
  obtain ⟨b, hb⟩ := hc
  apply (smul_eq_zero_iff_right (Nat.cast_ne_zero (R := ℚ) |>.mpr hk)).mp
  apply (smul_eq_zero_iff_right (Nat.cast_ne_zero (R := ℚ) |>.mpr (addOrderOf_pos c).ne')).mp
  rw [Nat.cast_smul_eq_nsmul, Nat.cast_smul_eq_nsmul,
    ← Submodule.Quotient.mk_smul, ← Submodule.Quotient.mk_smul,
    ← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff]
  change addOrderOf c • k • z.val - 0 ∈ LinearMap.range (concreteBoundary ℚ X (m + 1))
  refine ⟨castChainIntToRat (m + 2) b, ?_⟩
  rw [concreteBoundary_castChainIntToRat, hb, map_nsmul, hw, sub_zero]

/-- Finite integral singular homology in any degree forces rational homology to vanish
in that degree. -/
theorem rational_subsingleton_of_finite (n : ℕ) [Finite (SingularHomology ℤ X n)] :
    Subsingleton (SingularHomology ℚ X n) := by
  cases n with
  | zero =>
    cases isEmpty_or_nonempty X with
    | inl h => exact TopologyByExample.isEmpty_singularHomology_subsingleton ℚ 0
    | inr h =>
      obtain ⟨x⟩ := h
      let e := TopologyByExample.pathConnectedSingularHomologyZeroEquiv (X := PUnit.{u + 1}) ℤ
      let f := ContinuousMap.const PUnit.{u + 1} x
      have : Finite ℤ := Finite.of_injective (fun a ↦ singularHomologyMap ℤ f 0 (e.symm a))
        (by
          intro a b h
          have he := congrArg (singularHomologyZeroAug ℤ X) h
          rw [singularHomologyZeroAug_naturality, singularHomologyZeroAug_naturality] at he
          exact e.symm.injective (e.injective he))
      exact (not_finite ℤ).elim
  | succ m =>
    let e := singularHomologySuccEquivConcrete ℚ X m
    have hz (a : SingularHomology ℚ X (m + 1)) : e a = 0 := by
      obtain ⟨z, h⟩ := Submodule.Quotient.mk_surjective _ (e a)
      exact h.symm.trans (rational_cycle_zero m z)
    exact ⟨fun a b ↦ e.injective ((hz a).trans (hz b).symm)⟩

end TopologyByExample.CWFirstHomology

end
end _Consolidated_003

-- Source: CWFirstHomology/SuspensionBasic.lean
section _Consolidated_004

/-!
# The unreduced suspension

For a nonempty base, collapse the two ends of a cylinder to distinct poles. Their open
complements are contractible, and their intersection deformation retracts onto the equator.
The open-cover theorems give simple connectivity for a path-connected base and the
suspension isomorphism in positive degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology Filter Function
open scoped unitInterval

namespace TopologyByExample

universe u

/-- Two points of the cylinder represent the same suspension point when they are equal
or lie on the same end. -/
@[expose] def suspensionSetoid (X : Type u) : Setoid (X × Icc (-1 : ℝ) 1) where
  r a b := a.2 = b.2 ∧ (a.1 = b.1 ∨ (a.2 : ℝ) = -1 ∨ (a.2 : ℝ) = 1)
  iseqv := by
    refine ⟨fun _ ↦ ⟨rfl, Or.inl rfl⟩, ?_, ?_⟩
    · rintro a b ⟨h, h'⟩
      exact ⟨h.symm, h'.imp Eq.symm (by rw [h]; exact id)⟩
    · rintro a b c ⟨hab, hx⟩ ⟨hbc, hy⟩
      refine ⟨hab.trans hbc, ?_⟩
      rcases hx with h | h
      · rw [hab, h]
        exact hy
      · exact Or.inr h

/-- The suspension, formed by collapsing each end of the cylinder over `X` separately. -/
@[expose] def Suspension (X : Type u) := Quotient (suspensionSetoid X)

namespace Suspension

variable {X : Type u}

local notation "J" => Icc (-1 : ℝ) 1

/-- Projection from the cylinder. -/
@[expose] def mk (p : X × J) : Suspension X := Quotient.mk (suspensionSetoid X) p

theorem mk_eq_iff {p q : X × J} :
    mk p = mk q ↔ p.2 = q.2 ∧ (p.1 = q.1 ∨ (p.2 : ℝ) = -1 ∨ (p.2 : ℝ) = 1) :=
  Quotient.eq

/-- Signed height, equal to `±1` at the poles. -/
@[expose] def height (z : Suspension X) : J :=
  Quotient.lift (s := suspensionSetoid X) Prod.snd (fun _ _ h ↦ h.1) z

@[simp] theorem height_mk (p : X × J) : height (mk p) = p.2 := rfl

/-- The base coordinate, chosen arbitrarily at the poles. -/
@[expose] def base (z : Suspension X) : X := (Quotient.out (s := suspensionSetoid X) z).1

@[simp] theorem mk_base_height (z : Suspension X) : mk (base z, height z) = z := by
  let p := Quotient.out (s := suspensionSetoid X) z
  have hp : mk p = z := Quotient.out_eq _
  have ht : height z = p.2 := (congrArg height hp).symm
  rw [ht]
  exact hp

theorem base_mk (p : X × J) (hl : (p.2 : ℝ) ≠ -1) (hr : (p.2 : ℝ) ≠ 1) :
    base (mk p) = p.1 := by
  exact ((mk_eq_iff.mp (mk_base_height (mk p))).2).resolve_right (not_or.mpr ⟨hl, hr⟩)

variable [TopologicalSpace X]

instance : TopologicalSpace (Suspension X) :=
  inferInstanceAs (TopologicalSpace (Quotient (suspensionSetoid X)))

instance [CompactSpace X] : CompactSpace (Suspension X) :=
  inferInstanceAs (CompactSpace (Quotient (suspensionSetoid X)))

theorem quotient_mk : IsQuotientMap (mk (X := X)) :=
  isQuotientMap_quotient_mk' (s := suspensionSetoid X)

@[fun_prop] theorem continuous_mk : Continuous (mk (X := X)) := quotient_mk.continuous

@[fun_prop] theorem continuous_height : Continuous (height (X := X)) :=
  quotient_mk.continuous_iff.mpr continuous_snd

/-- The complement of the level at height `-a`, a pole when `a = ±1`. -/
@[expose] def cap (a : ℝ) : Set (Suspension X) := {z | (height z : ℝ) ≠ -a}

theorem isOpen_cap (a : ℝ) : IsOpen (cap (X := X) a) :=
  isOpen_ne_fun (continuous_subtypeVal.comp continuous_height) continuous_const

omit [TopologicalSpace X] in
theorem cap_cover : cap (X := X) 1 ∪ cap (-1) = univ := by
  ext z
  simp only [mem_union, cap, mem_ofPred_eq, neg_neg, mem_univ, iff_true]
  by_cases h : (height z : ℝ) = -1
  · exact Or.inr (by rw [h]; norm_num)
  · exact Or.inl h

omit [TopologicalSpace X] in
theorem mem_inter {z : Suspension X} :
    z ∈ cap 1 ∩ cap (-1) ↔ (height z : ℝ) ≠ -1 ∧ (height z : ℝ) ≠ 1 := by
  simp only [mem_inter_iff, cap, mem_ofPred_eq, neg_neg]

theorem continuousOn_base :
    ContinuousOn (base (X := X)) (cap 1 ∩ cap (-1)) := by
  apply (quotient_mk.continuousOn_isOpen_iff ((isOpen_cap 1).inter (isOpen_cap (-1)))).mpr
  apply continuous_fst.continuousOn.congr
  intro p hp
  exact base_mk p (mem_inter.mp hp).1 (mem_inter.mp hp).2

instance [T2Space X] : T2Space (Suspension X) := by
  refine t2Space_iff_disjoint_nhds.mpr fun z w hzw ↦ ?_
  by_cases h : height z = height w
  · have hn : base z ≠ base w ∧ (height z : ℝ) ≠ -1 ∧ (height z : ℝ) ≠ 1 := by
      have h' : ¬(base z = base w ∨ (height z : ℝ) = -1 ∨ (height z : ℝ) = 1) := by
        intro he
        exact hzw (by simpa only [mk_base_height] using
          (mk_eq_iff (p := (base z, height z)) (q := (base w, height w))).mpr ⟨h, he⟩)
      exact (not_or.mp h').imp_right not_or.mp
    have ho := (isOpen_cap (X := X) 1).inter (isOpen_cap (-1))
    have hz := continuousOn_base.continuousAt (ho.mem_nhds (mem_inter.mpr hn.2))
    have hw := continuousOn_base.continuousAt (ho.mem_nhds
      (mem_inter.mpr (show (height w : ℝ) ≠ -1 ∧ (height w : ℝ) ≠ 1 by rw [← h]; exact hn.2)))
    exact Tendsto.disjoint hz (disjoint_nhds_nhds.mpr hn.1) hw
  · exact Tendsto.disjoint continuous_height.continuousAt (disjoint_nhds_nhds.mpr h)
      continuous_height.continuousAt

private def blend (t : I) (u v : J) : J :=
  ⟨(1 - (t : ℝ)) * u + t * v,
    (convex_Icc (𝕜 := ℝ) (-1 : ℝ) 1) u.property v.property (sub_nonneg.mpr t.property.2)
      t.property.1 (sub_add_cancel _ _)⟩

@[fun_prop]
private theorem continuous_blend {Y : Type*} [TopologicalSpace Y]
    {t : Y → I} {u v : Y → J} (ht : Continuous t) (hu : Continuous u) (hv : Continuous v) :
    Continuous (fun y ↦ blend (t y) (u y) (v y)) := by
  unfold blend
  fun_prop

private theorem blend_zero (u v : J) : blend 0 u v = u := by
  apply Subtype.ext
  simp only [blend, Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, Subtype.coe_eta]

private theorem blend_one (u v : J) : blend 1 u v = v := by
  apply Subtype.ext
  simp only [blend, Icc.coe_one, sub_self, zero_mul, one_mul, zero_add, Subtype.coe_eta]

private theorem blend_self (t : I) (u : J) : blend t u u = u := by
  apply Subtype.ext
  change (1 - (t : ℝ)) * u + t * u = _
  ring

private theorem blend_ne {a : ℝ} (ha : a = -1 ∨ a = 1) (t : I) {u v : J}
    (hu : (u : ℝ) ≠ a) (hv : (v : ℝ) ≠ a) : (blend t u v : ℝ) ≠ a := by
  have h := t.property
  change (1 - (t : ℝ)) * u + t * v ≠ a
  rcases ha with rfl | rfl
  · have hv' := lt_of_le_of_ne v.property.1 (Ne.symm hv)
    by_cases ht : (t : ℝ) = 0
    · simpa only [ht, sub_zero, one_mul, zero_mul, add_zero, ne_eq] using hu
    · have hp := mul_pos (lt_of_le_of_ne h.1 (Ne.symm ht)) (sub_pos.mpr hv')
      exact ne_of_gt (by nlinarith [mul_nonneg (sub_nonneg.mpr h.2) (sub_nonneg.mpr u.property.1)])
  · have hv' := lt_of_le_of_ne v.property.2 hv
    by_cases ht : (t : ℝ) = 0
    · simpa only [ht, sub_zero, one_mul, zero_mul, add_zero, ne_eq] using hu
    · have hp := mul_pos (lt_of_le_of_ne h.1 (Ne.symm ht)) (sub_pos.mpr hv')
      exact ne_of_lt (by nlinarith [mul_nonneg (sub_nonneg.mpr h.2) (sub_nonneg.mpr u.property.2)])

omit [TopologicalSpace X] in
private theorem contraction_eq (a : J) (ha : (a : ℝ) = -1 ∨ (a : ℝ) = 1) (t : I)
    (p : X × J) (hp : (p.2 : ℝ) ≠ -(a : ℝ)) :
    mk (base (mk p), blend t p.2 a) = mk (p.1, blend t p.2 a) := by
  refine mk_eq_iff.mpr ⟨rfl, ?_⟩
  by_cases h : p.2 = a
  · rw [h, blend_self]
    exact Or.inr ha
  · left
    have h' : (p.2 : ℝ) ≠ (a : ℝ) := fun e ↦ h (Subtype.ext e)
    rcases ha with ha | ha
    · rw [ha, neg_neg] at hp
      rw [ha] at h'
      exact base_mk p h' hp
    · rw [ha] at hp h'
      exact base_mk p hp h'

/-- The complement of each pole contracts onto the other pole. -/
theorem contractible_cap [Nonempty X] (a : J) (ha : (a : ℝ) = -1 ∨ (a : ℝ) = 1) :
    ContractibleSpace (cap (X := X) a) := by
  have hne : (a : ℝ) ≠ -(a : ℝ) := by rcases ha with h | h <;> rw [h] <;> norm_num
  have hneg : -(a : ℝ) = -1 ∨ -(a : ℝ) = 1 := by
    rcases ha with h | h <;> rw [h] <;> norm_num
  let x : X := Classical.arbitrary _
  let H : I × cap (X := X) a → cap (X := X) a :=
    fun p ↦ ⟨mk (base p.2.val, blend p.1 (height p.2.val) a),
      blend_ne hneg p.1 p.2.property hne⟩
  have hc : Continuous H := by
    apply (quotient_mk.restrictPreimage_isOpen (isOpen_cap a)).continuous_lift_prod_right
    apply Continuous.subtype_mk
    let f := fun p : I × (mk (X := X) ⁻¹' cap (a : ℝ)) ↦
      mk (p.2.val.1, blend p.1 p.2.val.2 a)
    have hf : Continuous f := by unfold f; fun_prop
    refine hf.congr (fun p ↦ ?_)
    exact (contraction_eq a ha p.1 p.2.val p.2.property).symm
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨⟨mk (x, a), hne⟩, ⟨⟨⟨H, hc⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩⟩
  · apply Subtype.ext
    change mk (base z.val, blend 0 (height z.val) a) = z.val
    rw [blend_zero, mk_base_height]
  · apply Subtype.ext
    change mk (base z.val, blend 1 (height z.val) a) = mk (x, a)
    rw [blend_one]
    exact mk_eq_iff.mpr ⟨rfl, Or.inr ha⟩

private def middle : J := ⟨0, by norm_num⟩

/-- Projection from the open cylinder and inclusion of the equator form a homotopy equivalence. -/
def interEquiv : ContinuousMap.HomotopyEquiv (cap (X := X) 1 ∩ cap (-1) : Set _) X where
  toFun := ⟨fun z ↦ base z.val, continuousOn_base.comp_continuous continuous_subtypeVal
    (fun z ↦ z.property)⟩
  invFun := ⟨fun x ↦ ⟨mk (x, middle), mem_inter.mpr (by norm_num [middle])⟩,
    by fun_prop⟩
  left_inv := by
    let H : I × (cap (X := X) 1 ∩ cap (-1) : Set _) → (cap (X := X) 1 ∩ cap (-1) : Set _) :=
      fun p ↦ ⟨mk (base p.2.val, blend p.1 middle (height p.2.val)), mem_inter.mpr
        ⟨blend_ne (Or.inl rfl) p.1 (by norm_num [middle]) (mem_inter.mp p.2.property).1,
          blend_ne (Or.inr rfl) p.1 (by norm_num [middle]) (mem_inter.mp p.2.property).2⟩⟩
    have hb : Continuous fun p : I × (cap (X := X) 1 ∩ cap (-1) : Set _) ↦ base p.2.val :=
      continuousOn_base.comp_continuous (by fun_prop) (fun p ↦ p.2.property)
    refine ⟨⟨⟨H, by unfold H; fun_prop⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩
    · apply Subtype.ext
      change mk (base z.val, blend 0 middle (height z.val)) = mk (base z.val, middle)
      rw [blend_zero]
    · apply Subtype.ext
      change mk (base z.val, blend 1 middle (height z.val)) = z.val
      rw [blend_one, mk_base_height]
  right_inv := by
    convert ContinuousMap.Homotopic.refl (ContinuousMap.id X) using 1
    ext x
    exact base_mk (x, middle) (by norm_num [middle]) (by norm_num [middle])

private theorem cap_pos [Nonempty X] : ContractibleSpace (cap (X := X) 1) :=
  contractible_cap ⟨1, by norm_num⟩ (Or.inr rfl)

private theorem cap_neg [Nonempty X] : ContractibleSpace (cap (X := X) (-1)) :=
  contractible_cap ⟨-1, by norm_num⟩ (Or.inl rfl)

/-- The suspension of a path-connected space is simply connected. -/
theorem simplyConnected [PathConnectedSpace X] : SimplyConnectedSpace (Suspension X) := by
  have := cap_pos (X := X)
  have := cap_neg (X := X)
  have := pathConnectedSpace_of_homotopyEquiv (interEquiv (X := X))
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (isOpen_cap 1) (isOpen_cap (-1)) cap_cover

/-- The suspension shifts singular homology up one degree in all positive degrees. -/
def homologyEquiv (R : Type) [CommRing R] [Nonempty X] {n : ℕ} (hn : 1 ≤ n) :
    SingularHomology R (Suspension X) (n + 1) ≃ₗ[R] SingularHomology R X n := by
  have := cap_pos (X := X)
  have := cap_neg (X := X)
  exact (mayerVietorisIsoOfContractibleCover R (isOpen_cap 1) (isOpen_cap (-1))
    cap_cover hn).trans (homotopyEquivSingularHomologyEquiv R interEquiv n)

end Suspension

end TopologyByExample

end
end _Consolidated_004

-- Source: CWFirstHomology/WedgeBasic.lean
section _Consolidated_005

/-!
# CW structures on wedges at vertices

The one-point union of two Hausdorff CW complexes along zero-cells has a CW structure.
The two copies of the vertex give a single zero-cell of the union.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Function Set Topology Metric

universe u

namespace TopologyByExample

namespace WedgeAt

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Homeomorphisms of the summands preserving the specified basepoints give a homeomorphism
of the wedges. -/
def congrHomeomorph {X' Y' : Type u} [TopologicalSpace X'] [TopologicalSpace Y']
    {x : X} {y : Y} {x' : X'} {y' : Y'} (f : X ≃ₜ X') (g : Y ≃ₜ Y')
    (hf : f x = x') (hg : g y = y') : WedgeAt X Y x y ≃ₜ WedgeAt X' Y' x' y' := by
  have h : (inl (x₀ := x') (y₀ := y') ∘ f) x = (inr ∘ g) y := by simp only [comp_apply, hf,
      inl_base, hg, inr_base]
  have h' : (inl (x₀ := x) (y₀ := y) ∘ f.symm) x' = (inr ∘ g.symm) y' := by
    simp only [← hf, comp_apply, Homeomorph.symm_apply_apply, inl_base, ← hg, inr_base]
  refine
    { toFun := paste (inl ∘ f) (inr ∘ g)
      invFun := paste (inl ∘ f.symm) (inr ∘ g.symm)
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := continuous_paste (continuous_inl.comp f.continuous)
        (continuous_inr.comp g.continuous) h
      continuous_invFun := continuous_paste (continuous_inl.comp f.symm.continuous)
        (continuous_inr.comp g.symm.continuous) h' }
  · intro z
    have hz : z ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
      rw [range_inl_union_range_inr]; trivial
    rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · simp only [paste_inl, comp_apply, Homeomorph.symm_apply_apply]
    · simp only [paste_inr _ _ h, comp_apply, paste_inr _ _ h', Homeomorph.symm_apply_apply]
  · intro z
    have hz : z ∈ range (inl (x₀ := x') (y₀ := y')) ∪ range inr := by
      rw [range_inl_union_range_inr]; trivial
    rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · simp only [paste_inl, comp_apply, Homeomorph.apply_symm_apply]
    · simp only [paste_inr _ _ h', comp_apply, paste_inr _ _ h, Homeomorph.apply_symm_apply]

/-- A partial equivalence followed by an injection with a left inverse. -/
def liftCWMap {A B C : Type*} (e : PartialEquiv A B) (i : B → C) (r : C → B)
    (hr : LeftInverse r i) : PartialEquiv A C where
  toFun := i ∘ e
  invFun := e.symm ∘ r
  source := e.source
  target := i '' e.target
  map_source' := fun a ha ↦ ⟨e a, e.map_source ha, rfl⟩
  map_target' := by
    rintro _ ⟨b, hb, rfl⟩
    dsimp only [comp_apply]
    rw [hr b]
    exact e.map_target hb
  left_inv' := fun a ha ↦ by
    dsimp only [comp_apply]
    rw [hr, e.left_inv ha]
  right_inv' := by
    rintro _ ⟨b, hb, rfl⟩
    dsimp only [comp_apply]
    rw [hr, e.right_inv hb]

variable (cx : CWComplex (univ : Set X)) (cy : CWComplex (univ : Set Y))
variable (ix : cx.cell 0) (iy : cy.cell 0)

/-- The wedge of two CW complexes at chosen zero-cells. -/
abbrev CWWedge := WedgeAt X Y (cx.map 0 ix 0) (cy.map 0 iy 0)

/-- The `n`-cells of the wedge: those of the left summand and those of the right summand other
than the chosen zero-cell. -/
abbrev wedgeCell (n : ℕ) :=
  cx.cell n ⊕ {j : cy.cell n // (⟨n, j⟩ : Σ m, cy.cell m) ≠ ⟨0, iy⟩}

/-- The characteristic maps of the wedge, pushed forward from the summands. -/
def wedgeMap (n : ℕ) : wedgeCell cx cy iy n → PartialEquiv (Fin n → ℝ)
    (CWWedge cx cy ix iy)
  | .inl i => liftCWMap (cx.map n i) inl retractLeft retractLeft_inl
  | .inr j => liftCWMap (cy.map n j.val) inr retractRight retractRight_inr

/-- The wedge cell corresponding to a cell of the right summand; its chosen zero-cell becomes that
of the left summand. -/
def rightWedgeIndex (n : ℕ) (j : cy.cell n) : wedgeCell cx cy iy n := by
  classical
  by_cases h : (⟨n, j⟩ : Σ m, cy.cell m) = ⟨0, iy⟩
  · have hn : n = 0 := congrArg Sigma.fst h
    subst n
    exact .inl ix
  · exact .inr ⟨j, h⟩

theorem wedgeMap_left (n : ℕ) (i : cx.cell n) (w : Fin n → ℝ) :
    wedgeMap cx cy ix iy n (.inl i) w = inl (cx.map n i w) :=
  rfl

theorem wedgeMap_right (n : ℕ) (j : cy.cell n) (w : Fin n → ℝ) :
    wedgeMap cx cy ix iy n (rightWedgeIndex cx cy ix iy n j) w = inr (cy.map n j w) := by
  classical
  unfold rightWedgeIndex
  split
  · rename_i h
    obtain ⟨rfl, hj⟩ := Sigma.mk.inj_iff.mp h
    obtain rfl : j = iy := eq_of_heq hj
    obtain rfl : w = 0 := Subsingleton.elim _ _
    exact inl_base.trans inr_base.symm
  · rfl

theorem cwWedgeDisjoint :
    (univ : Set (Σ n, wedgeCell cx cy iy n)).PairwiseDisjoint
      (fun ni ↦ wedgeMap cx cy ix iy ni.1 ni.2 '' ball 0 1) := by
  have rightBaseNotMem : ∀ n (j : {j : cy.cell n // (⟨n, j⟩ : Σ m, cy.cell m) ≠ ⟨0, iy⟩}),
      cy.map 0 iy 0 ∉ cy.map n j.val '' ball 0 1 := by
    intro n j hj
    have hd := cy.pairwiseDisjoint' (mem_univ (⟨n, j.val⟩ : Σ m, cy.cell m))
      (mem_univ (⟨0, iy⟩ : Σ m, cy.cell m)) j.property
    exact Set.disjoint_left.mp hd hj ⟨0, mem_ball_self zero_lt_one, rfl⟩
  rintro ⟨n, i | i⟩ _ ⟨m, j | j⟩ _ hne
  · change Disjoint ((inl ∘ cx.map n i) '' ball 0 1) ((inl ∘ cx.map m j) '' ball 0 1)
    have hd := cx.pairwiseDisjoint' (mem_univ (⟨n, i⟩ : Σ m, cx.cell m))
      (mem_univ (⟨m, j⟩ : Σ m, cx.cell m)) (by
        intro h
        obtain ⟨rfl, hij⟩ := Sigma.mk.inj_iff.mp h
        obtain rfl : i = j := eq_of_heq hij
        exact hne rfl)
    rw [Set.disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, h⟩
    exact Set.disjoint_left.mp hd ⟨a, ha, rfl⟩ ⟨b, hb, inl_injective h⟩
  · change Disjoint ((inl ∘ cx.map n i) '' ball 0 1) ((inr ∘ cy.map m j.val) '' ball 0 1)
    rw [Set.disjoint_left]
    rintro _ ⟨a, _, rfl⟩ ⟨b, hb, h⟩
    exact rightBaseNotMem m j ⟨b, hb, (inl_eq_inr_iff.mp h.symm).2⟩
  · change Disjoint ((inr ∘ cy.map n i.val) '' ball 0 1) ((inl ∘ cx.map m j) '' ball 0 1)
    rw [disjoint_comm, Set.disjoint_left]
    rintro _ ⟨a, _, rfl⟩ ⟨b, hb, h⟩
    exact rightBaseNotMem n i ⟨b, hb, (inl_eq_inr_iff.mp h.symm).2⟩
  · have hd := cy.pairwiseDisjoint' (mem_univ (⟨n, i.val⟩ : Σ m, cy.cell m))
      (mem_univ (⟨m, j.val⟩ : Σ m, cy.cell m)) (by
        intro h
        obtain ⟨rfl, hij⟩ := Sigma.mk.inj_iff.mp h
        obtain rfl : i = j := Subtype.ext (eq_of_heq hij)
        exact hne rfl)
    change Disjoint ((inr ∘ cy.map n i.val) '' ball 0 1)
      ((inr ∘ cy.map m j.val) '' ball 0 1)
    rw [Set.disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, h⟩
    exact Set.disjoint_left.mp hd ⟨a, ha, rfl⟩ ⟨b, hb, inr_injective h⟩

theorem liftCWMapsTo {X' Z : Type*} [TopologicalSpace X']
    (c : CWComplex (univ : Set X')) (D : ℕ → Type*) (f : ∀ n, D n → (Fin n → ℝ) → Z)
    (k : ∀ n, c.cell n → D n) (g : X' → Z)
    (heq : ∀ n i w, f n (k n i) w = g (c.map n i w)) (n : ℕ) (i : c.cell n) :
    ∃ K : Π m, Finset (D m),
      MapsTo (g ∘ c.map n i) (sphere 0 1)
        (⋃ (m < n) (j ∈ K m), f m j '' closedBall 0 1) := by
  classical
  obtain ⟨J, hJ⟩ := c.mapsTo' n i
  refine ⟨fun m ↦ (J m).image (k m), fun w hw ↦ ?_⟩
  obtain ⟨m, hmn, j, hj, v, hv, h⟩ := by
    simpa only [mem_iUnion, exists_prop, mem_image] using hJ hw
  simpa only [mem_iUnion, exists_prop, mem_image] using
    (show ∃ m, m < n ∧ ∃ j ∈ (J m).image (k m), ∃ v ∈ closedBall 0 1,
        f m j v = (g ∘ c.map n i) w from
      ⟨m, hmn, k m j, Finset.mem_image_of_mem _ hj, v, hv,
        (heq _ _ _).trans (congrArg g h)⟩)

theorem isClosed_inter_cell_of_isClosed_lift {X' Z : Type*}
    [TopologicalSpace X'] [TopologicalSpace Z] (g : X' → Z) (hg : Continuous g)
    (hi : Injective g) (A : Set Z) (B : Set X') (hc : IsClosed (A ∩ g '' B)) :
    IsClosed ((g ⁻¹' A) ∩ B) := by
  simpa only [preimage_inter, hi.preimage_image] using hc.preimage hg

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

/-- Gluing Hausdorff CW complexes at chosen zero-cells gives a CW complex. -/
theorem cwComplexSpace_of_zeroCells [T2Space X] [T2Space Y] :
    CWComplexSpace (WedgeAt X Y (cx.map 0 ix 0) (cy.map 0 iy 0)) := by
  have : T2Space (CWWedge cx cy ix iy) :=
    (t2Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩
  exact ⟨inferInstance, ⟨cwComplex cx cy ix iy⟩⟩

end WedgeAt

namespace CWManifolds

/-- Two projective planes joined at a point form a CW complex. -/
theorem realProjectivePlaneWedge_cwComplexSpace (x y : RealProjectivePlane) :
    CWComplexSpace (WedgeAt RealProjectivePlane RealProjectivePlane x y) := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  let c := cwComplexOfAntipodalQuotient (n := 2) RealProjectivePlane.ofSphere
    RealProjectivePlane.continuous_ofSphere RealProjectivePlane.surjective_ofSphere
    RealProjectivePlane.ofSphere_eq_iff
  let i : c.cell 0 := PLift.up (Nat.zero_le 2)
  let p := c.map 0 i 0
  obtain ⟨f, hf⟩ := realProjectivePlane_homogeneous.out p x
  obtain ⟨g, hg⟩ := realProjectivePlane_homogeneous.out p y
  have : CWComplexSpace (WedgeAt RealProjectivePlane RealProjectivePlane p p) :=
    WedgeAt.cwComplexSpace_of_zeroCells c c i i
  exact cwComplexSpace_of_homeomorph (WedgeAt.congrHomeomorph f g hf hg)

/-- Two projective planes joined at a point form a compact space. -/
theorem realProjectivePlaneWedge_compactSpace (x y : RealProjectivePlane) :
    CompactSpace (WedgeAt RealProjectivePlane RealProjectivePlane x y) :=
  WedgeAt.compactSpace_iff.2 ⟨RealProjectivePlane.compactSpace, RealProjectivePlane.compactSpace⟩

/-- Two projective planes joined at a point form a path-connected space. -/
theorem realProjectivePlaneWedge_pathConnectedSpace (x y : RealProjectivePlane) :
    PathConnectedSpace (WedgeAt RealProjectivePlane RealProjectivePlane x y) :=
  ⟨inferInstance, (WedgeAt.pathPreconnectedSpace_iff.2
    ⟨RealProjectivePlane.pathPreconnectedSpace, RealProjectivePlane.pathPreconnectedSpace⟩).joined⟩

/-- Two projective planes joined at a point have the fixed-point property. -/
theorem realProjectivePlaneWedge_fixedPointProperty (x y : RealProjectivePlane) :
    FixedPointProperty (WedgeAt RealProjectivePlane RealProjectivePlane x y) :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.2
    ⟨PolishSpaces.realProjectivePlane_fixedPointProperty,
      PolishSpaces.realProjectivePlane_fixedPointProperty⟩

end CWManifolds

end TopologyByExample

end
end _Consolidated_005

-- Source: CWFirstHomology/WedgeCover.lean
section _Consolidated_006

/-!
# Infinite fundamental groups of self-wedges

Suppose a T₁ space `X` has a covering with normal total space in which two different
points of a fibre can be joined by a path.
Pull the covering back along the fold map from the self-wedge to `X`. The given path in
one copy of the covering space and its reverse in the other form a loop in this pullback.
A circle-valued function detects one turn along that loop. Since projection of the
pullback induces an injection on fundamental groups, the wedge has infinite fundamental
group. The antipodal covering gives the example of the real projective plane.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.WedgeCover

variable {X E W : Type*} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace W]

/-- A pullback of a covering projection induces an injection on based fundamental groups. -/
theorem pullback_injective {p : E → X} (hp : IsCoveringMap p) (f : C(W, X))
    (z : {w : W × E // f w.1 = p w.2}) :
    Function.Injective (FundamentalGroup.map
      ⟨fun w : {w : W × E // f w.1 = p w.2} ↦ w.val.1, continuous_subtypeVal.fst⟩ z) := by
  let P := {w : W × E // f w.1 = p w.2}
  let fst : C(P, W) := ⟨fun w ↦ w.val.1, continuous_subtypeVal.fst⟩
  let snd : C(P, E) := ⟨fun w ↦ w.val.2, continuous_subtypeVal.snd⟩
  suffices hi : Function.Injective (fun q : Path.Homotopic.Quotient z z ↦ q.map fst) by
    rintro ⟨q⟩ ⟨r⟩ h
    exact congrArg CategoryTheory.End.of (hi (congrArg CategoryTheory.End.asHom h))
  intro q r
  induction q using Path.Homotopic.Quotient.ind with
  | mk q =>
  induction r using Path.Homotopic.Quotient.ind with
  | mk r =>
  change Path.Homotopic.Quotient.mk (q.map fst.continuous) =
    Path.Homotopic.Quotient.mk (r.map fst.continuous) → _
  rw [Path.Homotopic.Quotient.eq, Path.Homotopic.Quotient.eq]
  rintro ⟨H⟩
  let G := H.compContinuousMap f
  let K := hp.liftHomotopyRel G
    (f₀' := snd.comp q.toContinuousMap) (f₁' := snd.comp r.toContinuousMap)
    ⟨0, .inl rfl, by simp⟩ (funext fun t ↦ (q t).property.symm)
      (funext fun t ↦ (r t).property.symm)
  have hK (u : I × I) : f (H u) = p (K u) := by
    exact (congr_fun (hp.liftHomotopy_lifts G.toContinuousMap (snd.comp q.toContinuousMap)
      (fun t ↦ (G.apply_zero t).trans (q t).property)) u).symm
  refine ⟨{ toContinuousMap := ⟨fun u ↦ ⟨(H u, K u), hK u⟩,
              (H.continuous.prodMk K.continuous).subtype_mk _⟩
            map_zero_left := fun t ↦ Subtype.ext (Prod.ext (H.apply_zero t) (K.apply_zero t))
            map_one_left := fun t ↦ Subtype.ext (Prod.ext (H.apply_one t) (K.apply_one t))
            prop' := fun s t ht ↦ Subtype.ext (Prod.ext (H.prop s t ht) (K.prop s t ht)) }⟩

/-- A circle-valued function which winds once on a loop rules out a finite fundamental group.
The loop here is given as two paths with compatible real lifts. -/
theorem infinite_of_winding (f : C(W, AddCircle (1 : ℝ))) {a b : W}
    (u : Path a b) (v : Path b a) (s t : C(I, ℝ))
    (hs : ∀ i, (s i : AddCircle (1 : ℝ)) = f (u i))
    (ht : ∀ i, (t i : AddCircle (1 : ℝ)) = f (v i))
    (hs₀ : s 0 = 0) (hst : s 1 = t 0) (ht₁ : t 1 = 1) :
    Infinite (FundamentalGroup W a) := by
  let c : ℝ → AddCircle (1 : ℝ) := (↑)
  let cov := AddCircle.isAddQuotientCoveringMap_coe (1 : ℝ)
  let e : c ⁻¹' {f a} := ⟨s 0, (hs 0).trans (congrArg f u.source)⟩
  let g := (cov.fundamentalGroupToMulOpposite e).comp (FundamentalGroup.map f a)
  let γ : FundamentalGroup W a := .of (.mk (u.trans v))
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := isOfFinOrder_iff_pow_eq_one.mp (isOfFinOrder_of_finite γ)
  have hzero : g γ = 1 := (isOfFinOrder_iff_eq_one _).mp
    (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, by rw [← map_pow, hn', map_one]⟩)
  have he := cov.fundamentalGroupToMulOpposite_eq_one_iff.mp hzero
  change cov.isCoveringMap.monodromy
    (.mk ((u.trans v).map f.continuous)) e = e at he
  rw [Path.map_trans, Path.Homotopic.Quotient.mk_trans,
    IsCoveringMap.monodromy_trans_apply] at he
  have hu := cov.isCoveringMap.monodromy_eq_apply_one
    (γ := u.map f.continuous) (e := e) (Γ := s) (funext hs) rfl
  have hv := cov.isCoveringMap.monodromy_eq_apply_one
    (γ := v.map f.continuous) (Γ := t) (funext ht) (hst.symm.trans hu.symm)
  rw [he, ht₁] at hv
  exact zero_ne_one (hs₀.symm.trans hv)

/-- Separate one point of a closed discrete fibre from the others, sending the whole
fibre to zero modulo one. -/
private theorem exists_height [T1Space X] [NormalSpace E] {p : E → X} (hp : IsCoveringMap p)
    {a b : E} (hne : a ≠ b) (heq : p a = p b) :
    ∃ h : C(E, ℝ), h a = 0 ∧ h b = 1 ∧
      ∀ y, p y = p a → (h y : AddCircle (1 : ℝ)) = 0 := by
  let F := p ⁻¹' {p a}
  have hd : IsDiscrete F := isDiscrete_iff_discreteTopology.mpr (hp (p a)).1
  have hc : IsClosed F := isClosed_singleton.preimage hp.continuous
  have hs : IsClosed ({a} : Set E) :=
    isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr rfl) hd hc
  have ht : IsClosed (F \ {a}) := isClosed_of_subset_discrete_closed sdiff_subset hd hc
  obtain ⟨h, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed hs ht disjoint_sdiff_self_right
  refine ⟨h, h₀ (mem_singleton a), h₁ (show b ∈ F \ {a} from ⟨heq.symm, hne.symm⟩), ?_⟩
  intro y hy
  by_cases ha : y = a
  · have hya : h y = 0 := h₀ ha
    simp only [hya, QuotientAddGroup.mk_zero]
  · have hyb : h y = 1 := h₁ (show y ∈ F \ {a} from ⟨hy, ha⟩)
    rw [hyb, AddCircle.coe_period]

open WedgeAt

/-- A self-wedge has infinite fundamental group at the wedge point if a covering has two
distinct points in the fibre over it joined by a path in the total space. -/
theorem infinite_selfWedge [T1Space X] [NormalSpace E] {p : E → X} (hp : IsCoveringMap p)
    {a b : E} (hne : a ≠ b) (heq : p a = p b) (γ : Path a b) :
    Infinite (FundamentalGroup (WedgeAt X X (p a) (p a)) glue) := by
  classical
  let x := p a
  let D := WedgeAt X X x x
  let fold : C(D, X) := ⟨paste id id, continuous_paste continuous_id continuous_id rfl⟩
  let P := {w : D × E // fold w.1 = p w.2}
  let z₀ : P := ⟨(glue, a), rfl⟩
  let z₁ : P := ⟨(glue, b), heq⟩
  suffices h : Infinite (FundamentalGroup P z₀) from
    Infinite.of_injective _ (pullback_injective hp fold z₀)
  obtain ⟨h, ha, hb, hf⟩ := exists_height hp hne heq
  let π : P → D := fun z ↦ z.val.1
  have hπ : Continuous π := continuous_subtypeVal.fst
  let L := π ⁻¹' range (inl (x₀ := x) (y₀ := x))
  let R := π ⁻¹' range (inr (x₀ := x) (y₀ := x))
  let F : P → AddCircle (1 : ℝ) := fun z ↦ if z ∈ L then ↑(h z.val.2) else 0
  have hL (z : P) (hz : z ∈ L) : F z = ↑(h z.val.2) := ite_eq_left hz
  have hR (z : P) (hz : z ∈ R) : F z = 0 := by
    by_cases hz' : z ∈ L
    · have hz₀ : π z = glue := by
        have hi : π z ∈ range inl ∩ range inr := ⟨hz', hz⟩
        rwa [WedgeAt.range_inl_inter_range_inr, mem_singleton_iff] at hi
      rw [hL z hz']
      exact hf _ (z.property.symm.trans (congrArg fold hz₀))
    · exact ite_eq_right hz'
  have hF : Continuous F := by
    have hl : IsClosed L := (isClosedEmbedding_inl isClosed_singleton).isClosed_range.preimage hπ
    have hr : IsClosed R := (isClosedEmbedding_inr isClosed_singleton).isClosed_range.preimage hπ
    have hLR : L ∪ R = univ := by
      dsimp only [L, R]
      rw [← preimage_union, WedgeAt.range_inl_union_range_inr, preimage_univ]
    rw [← continuousOn_univ, ← hLR, continuousOn_union_iff_of_isClosed hl hr]
    have H : Continuous (fun z : P ↦ (h z.val.2 : AddCircle (1 : ℝ))) :=
      (AddCircle.continuous_mk' (1 : ℝ)).comp (h.continuous.comp continuous_subtypeVal.snd)
    exact ⟨H.continuousOn.congr hL, continuousOn_const.congr hR⟩
  let u : Path z₀ z₁ :=
    { toFun := fun t ↦ ⟨(inl (p (γ t)), γ t), paste_inl id id _⟩
      continuous_toFun :=
        ((WedgeAt.continuous_inl.comp (hp.continuous.comp γ.continuous)).prodMk
          γ.continuous).subtype_mk _
      source' := Subtype.ext (Prod.ext (by simp only [Path.source, inl_base, x, z₀]) γ.source)
      target' := Subtype.ext (Prod.ext (by simp [x, z₁, ← heq]) γ.target) }
  let v : Path z₁ z₀ :=
    { toFun := fun t ↦ ⟨(inr (p (γ.symm t)), γ.symm t), paste_inr id id rfl _⟩
      continuous_toFun :=
        ((WedgeAt.continuous_inr.comp (hp.continuous.comp γ.symm.continuous)).prodMk
          γ.symm.continuous).subtype_mk _
      source' := Subtype.ext (Prod.ext (by simp [x, z₁, ← heq]) γ.symm.source)
      target' := Subtype.ext (Prod.ext (by simp [x, z₀]) γ.symm.target) }
  refine infinite_of_winding ⟨F, hF⟩ u v (h.comp γ.toContinuousMap) (.const I 1)
    (fun t ↦ (hL (u t) ⟨p (γ t), rfl⟩).symm) (fun t ↦ ?_) (by simp [ha]) (by simp [hb]) rfl
  exact (AddCircle.coe_period (1 : ℝ)).trans (hR (v t) ⟨p (γ.symm t), rfl⟩).symm

/-- Wedging two real projective planes gives an infinite fundamental group. -/
theorem projectivePlane_not_finiteFundamentalGroup (x : RealProjectivePlane) :
    ¬FiniteFundamentalGroupSpace (WedgeAt RealProjectivePlane RealProjectivePlane x x) := by
  let := RealProjectivePlane.t2Space
  let : PathConnectedSpace (EuclSphere 2) := euclSphere_pathConnected 1
  obtain ⟨a, rfl⟩ := RealProjectivePlane.surjective_ofSphere x
  let b : EuclSphere 2 := ⟨-a.val, by
    simp [mem_sphere_zero_iff_norm.mp a.property]⟩
  have hne : a ≠ b := by
    intro he
    have h : a.val = -a.val := congrArg Subtype.val he
    have hz : a.val = 0 := by
      ext i
      exact neg_eq_self.mp (congrArg (fun v : EuclideanSpace ℝ (Fin 3) ↦ v i) h.symm)
    simpa only [hz, norm_zero, zero_ne_one] using mem_sphere_zero_iff_norm.mp a.property
  have heq := (RealProjectivePlane.ofSphere_eq_iff a b).mpr (Or.inr (neg_neg a.val).symm)
  have hi := infinite_selfWedge isCoveringMap_ofSphere hne heq
    (PathConnectedSpace.somePath a b)
  exact fun H ↦ hi.not_finite (H.out glue)

end TopologyByExample.OpenProblems.Solutions.WedgeCover

end
end
end _Consolidated_006

-- Source: CWFirstHomology/Lift.lean
section _Consolidated_007

/-!
# Lifting circle coordinates on spaces with the fixed-point property

Represent a map into the circle by an arbitrary choice of real coordinates
modulo integers. Two branches of the coordinate differ by a locally constant
integer. The path intersection theorem lets us extend a branch over one path
component at a time, starting with the usual two charts of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

universe u

variable {X : Type u} [TopologicalSpace X]

/-- An integer adjustment that makes real coordinates continuous on an open set. -/
def Branch (p : X → ℝ) (U : Set X) (f : X → ℤ) : Prop :=
  ∀ x ∈ U, ContinuousAt (fun y ↦ p y - f y) x

/-- Differences of branches are locally constant. -/
theorem branch_difference {p : X → ℝ} {f g : X → ℤ} {x : X}
    (hf : ContinuousAt (fun y ↦ p y - f y) x) (hg : ContinuousAt (fun y ↦ p y - g y) x) :
    ∀ᶠ y in 𝓝 x, f y - g y = f x - g x := by
  have h : ContinuousAt (fun y ↦ f y - g y) x := by
    rw [Int.isClosedEmbedding_coe_real.isEmbedding.continuousAt_iff]
    convert hg.sub hf using 1
    ext y
    simp only [Function.comp_apply, Int.cast_sub, Pi.sub_apply, sub_sub_sub_cancel_left]
  exact h ((isOpen_discrete {f x - g x}).mem_nhds (mem_singleton _))

private theorem difference_eq {p : X → ℝ} {U V : Set X} {f g : X → ℤ}
    (hf : Branch p U f) (hg : Branch p V g) {x y : X} (h : JoinedIn (U ∩ V) x y) :
    f x - g x = f y - g y := by
  obtain ⟨γ, hγ⟩ := h
  have hc : IsLocallyConstant (fun t ↦ f (γ t) - g (γ t)) := by
    rw [IsLocallyConstant.iff_eventually_eq]
    exact fun t ↦ γ.continuous.continuousAt.eventually
      (branch_difference (hf _ (hγ t).1) (hg _ (hγ t).2))
  simpa only [Path.source, Path.target] using hc.apply_eq_of_preconnectedSpace 0 1

variable [LocallyPathConnectedSpace X] (hX : PathOverlap X)

include hX

private theorem extend_component {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) {p : X → ℝ} {f g : X → ℤ} (hf : Branch p U f)
    (hg : Branch p V g) (x : X) (hx : x ∈ U) :
    ∃ k, Branch p (pathComponentIn U x ∪ V) k := by
  classical
  let A := pathComponentIn U x
  have ho : IsOpen A := hU.pathComponentIn x
  have aux : ∀ D : Set X, ∃ n : ℤ, ∀ y ∈ A ∩ V, pathComponentIn V y = D → f y - g y = n := by
    intro D
    by_cases hd : ∃ z ∈ A ∩ V, pathComponentIn V z = D
    · obtain ⟨z, hz, rfl⟩ := hd
      refine ⟨f z - g z, fun y hy he ↦ difference_eq hf hg ?_⟩
      have hcov : A ∪ (V ∪ (U \ A)) = univ := by
        have : A ⊆ U := pathComponentIn_subset
        grind
      have hpath := hX ho (hV.union (open_diff_component hU x)) hcov
        ((isPathConnected_pathComponentIn hx).joinedIn y hy.1 z hz.1)
        (JoinedIn.mono (U := V) (show z ∈ pathComponentIn V y by
          rw [he]; exact mem_pathComponentIn_self hz.2) subset_union_left)
      exact hpath.mono fun a ha ↦
        ⟨pathComponentIn_subset ha.1, ha.2.resolve_right fun h ↦ h.2 ha.1⟩
    · exact ⟨0, fun y hy he ↦ (hd ⟨y, hy, he⟩).elim⟩
  choose n hn using aux
  let k := fun y ↦ if y ∈ A then f y else g y + n (pathComponentIn V y)
  refine ⟨k, fun y hy ↦ ?_⟩
  rcases hy with ha | hv
  · apply (hf y (pathComponentIn_subset ha)).congr
    filter_upwards [ho.mem_nhds ha] with z hz
    simp only [hz, ↓reduceIte, k]
  · apply ((hg y hv).sub (continuousAt_const (y := (n (pathComponentIn V y) : ℝ)))).congr
    filter_upwards [(hV.pathComponentIn y).mem_nhds (mem_pathComponentIn_self hv)] with z hz
    have he := pathComponentIn_congr hz
    have hk : k z = g z + n (pathComponentIn V y) := by
      unfold k
      split
      · rename_i ha
        have := hn _ z ⟨ha, pathComponentIn_subset hz⟩ he
        omega
      · rw [he]
    dsimp only [Pi.sub_apply]
    rw [hk, Int.cast_add, sub_sub]

variable [CompactSpace X]

private theorem combine_branches {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) {p : X → ℝ} {f g : X → ℤ} (hf : Branch p U f) (hg : Branch p V g) :
    ∃ k, Branch p univ k := by
  let P := fun S : Set X ↦ ∀ W : Set X, IsOpen W → V ⊆ W → (∃ r, Branch p W r) →
    ∃ T : Set X, IsOpen T ∧ W ⊆ T ∧ S ⊆ T ∧ ∃ r, Branch p T r
  have h : P Vᶜ := by
    refine hV.isClosed_compl.isCompact.induction_on (p := P) ?_ ?_ ?_ ?_
    · exact fun W hw _ hr ↦ ⟨W, hw, Subset.rfl, empty_subset _, hr⟩
    · intro S T hst hT W hw hv hr
      obtain ⟨R, ho, hl, hs, hr⟩ := hT W hw hv hr
      exact ⟨R, ho, hl, hst.trans hs, hr⟩
    · intro S T hs ht W hw hv hr
      obtain ⟨R, ho, hl, hs', hr⟩ := hs W hw hv hr
      obtain ⟨Q, hq, hq', ht', hr⟩ := ht R ho (hv.trans hl) hr
      exact ⟨Q, hq, hl.trans hq', union_subset (hs'.trans hq') ht', hr⟩
    · intro x hx
      have hu : x ∈ U := (show x ∈ U ∪ V by rw [hUV]; trivial).resolve_right hx
      have ho := hU.pathComponentIn x
      refine ⟨_, mem_nhdsWithin_of_mem_nhds (ho.mem_nhds (mem_pathComponentIn_self hu)), ?_⟩
      rintro W hw hv ⟨r, hr⟩
      have hcov : U ∪ W = univ := univ_subset_iff.mp (hUV ▸ union_subset_union_right _ hv)
      exact ⟨_, ho.union hw, subset_union_right, subset_union_left,
        extend_component hX hU hw hcov hf hr x hu⟩
  obtain ⟨T, _, hv, hc, hr⟩ := h V hV Subset.rfl ⟨g, hg⟩
  rwa [show T = univ by grind] at hr

/-- Local real lifts of a circle coordinate give a global real lift on a compact
locally path connected space with the path intersection condition. The input
`p` is an arbitrary pointwise representative of a coordinate modulo `ℤ`. -/
theorem global_branch (p : X → ℝ)
    (h : ∀ x, ∃ f : X → ℤ, ContinuousAt (fun y ↦ p y - f y) x) :
    ∃ f : X → ℤ, Continuous (fun y ↦ p y - f y) := by
  let U := fun a : ℝ ↦ {x | Int.fract (p x + a) ≠ 0}
  have hc : ∀ a, ∀ x ∈ U a, ContinuousAt (fun y ↦ Int.fract (p y + a)) x := by
    intro a x hx
    obtain ⟨f, hf⟩ := h x
    have hn : p x - f x + a ≠ (⌊p x - f x + a⌋ : ℝ) := by
      intro he
      apply hx
      rw [← Int.fract_sub_intCast (p x + a) (f x), add_sub_right_comm, he, Int.fract_intCast]
    apply ((continuousAt_fract hn).comp
      (f := fun y ↦ p y - (f y : ℝ) + a) (hf.add continuousAt_const)).congr
    filter_upwards with y
    simp only [sub_add_eq_add_sub, Function.comp_apply, Int.fract_sub_intCast]
  have ho : ∀ a, IsOpen (U a) := fun a ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦
    (hc a x hx) (isOpen_ne.mem_nhds hx)
  have hb : ∀ a, Branch p (U a) (fun y ↦ ⌊p y + a⌋) := by
    intro a x hx
    apply ((hc a x hx).sub (continuousAt_const (y := a))).congr
    filter_upwards with y
    change Int.fract (p y + a) - a = p y - ↑⌊p y + a⌋
    rw [Int.fract]
    ring
  have hcov : U 0 ∪ U (1 / 2) = univ := by
    refine eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun hx ↦ ?_
    have hz : Int.fract (p x) = 0 := by simpa [U] using hx
    have he : p x = (⌊p x⌋ : ℝ) := sub_eq_zero.mp hz
    change Int.fract (p x + 1 / 2) ≠ 0
    rw [he, add_comm, Int.fract_add_intCast, Int.fract_eq_self.mpr (by norm_num)]
    norm_num
  obtain ⟨k, hk⟩ := combine_branches hX (ho _) (ho _) hcov (hb _) (hb _)
  exact ⟨k, continuous_iff_continuousAt.mpr fun x ↦ hk x trivial⟩

end TopologyByExample.CWFirstHomology

end
end _Consolidated_007

-- Source: CWFirstHomology/SuspensionCells.lean
section _Consolidated_008

/-!
# Suspensions of compact CW complexes

The two poles give the zero-cells. Each open cell of the base times the open interval
gives a cell of the next dimension. In the maximum norm on the characteristic cubes, the
first coordinate is the height and the remaining coordinates parametrize the base cell.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology Filter Function Metric

namespace TopologyByExample.Suspension

universe u

local notation "J" => Icc (-1 : ℝ) 1

private def clip : ℝ → J := projIcc (-1) 1 (by norm_num)

private theorem clip_val {s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1) : (clip s : ℝ) = s := by
  rw [clip, projIcc_of_mem _ hs]

private theorem clip_coe (s : J) : clip s = s := Subtype.ext (clip_val s.property)

private theorem ball_iff {n : ℕ} {v : Fin (n + 1) → ℝ} :
    v ∈ ball 0 1 ↔ (-1 < v 0 ∧ v 0 < 1) ∧ Fin.tail v ∈ ball 0 1 := by
  simp only [mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one, Fin.forall_fin_succ,
    Real.norm_eq_abs, abs_lt, Fin.tail]

private theorem closed_iff {n : ℕ} {v : Fin (n + 1) → ℝ} :
    v ∈ closedBall 0 1 ↔ v 0 ∈ Icc (-1 : ℝ) 1 ∧ Fin.tail v ∈ closedBall 0 1 := by
  simp only [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one,
    Fin.forall_fin_succ, Real.norm_eq_abs, abs_le, Fin.tail, mem_Icc]

private theorem tail_sphere {n : ℕ} {v : Fin (n + 1) → ℝ} (hv : v ∈ sphere 0 1)
    (hl : v 0 ≠ -1) (hr : v 0 ≠ 1) : Fin.tail v ∈ sphere 0 1 := by
  obtain ⟨h, ht⟩ := closed_iff.mp (sphere_subset_closedBall hv)
  rw [mem_sphere]
  apply le_antisymm (mem_closedBall.mp ht)
  by_contra! hlt
  have hmem := (ball_iff (v := v)).mpr ⟨⟨lt_of_le_of_ne h.1 hl.symm, lt_of_le_of_ne h.2 hr⟩, hlt⟩
  exact (mem_ball.mp hmem).ne (mem_sphere.mp hv)

variable {X : Type u} [TopologicalSpace X]

private theorem interior {n : ℕ} {v : Fin (n + 1) → ℝ} (hv : v ∈ ball 0 1) :
    (clip (v 0) : ℝ) ≠ -1 ∧ (clip (v 0) : ℝ) ≠ 1 := by
  rw [clip_val (closed_iff.mp (ball_subset_closedBall hv)).1]
  exact ⟨(ball_iff.mp hv).1.1.ne', (ball_iff.mp hv).1.2.ne⟩

omit [TopologicalSpace X] in
private theorem height_lt {z : Suspension X} (hz : z ∈ cap 1 ∩ cap (-1)) :
    -1 < (height z : ℝ) ∧ (height z : ℝ) < 1 := by
  obtain ⟨hl, hr⟩ := mem_inter.mp hz
  exact ⟨lt_of_le_of_ne (height z).property.1 hl.symm,
    lt_of_le_of_ne (height z).property.2 hr⟩

variable (c : CWComplex (univ : Set X))

private def prism (n : ℕ) (i : c.cell n) : PartialEquiv (Fin (n + 1) → ℝ) (Suspension X) where
  toFun v := mk (c.map n i (Fin.tail v), clip (v 0))
  invFun z := Fin.cons (height z : ℝ) ((c.map n i).symm (base z))
  source := ball 0 1
  target := {z | z ∈ cap 1 ∩ cap (-1) ∧ base z ∈ (c.map n i).target}
  map_source' v hv := by
    refine ⟨mem_inter.mpr (interior hv), ?_⟩
    rw [base_mk _ (interior hv).1 (interior hv).2]
    exact (c.map n i).map_source (by rw [c.source_eq]; exact (ball_iff.mp hv).2)
  map_target' z hz := by
    rw [ball_iff, Fin.cons_zero, Fin.tail_cons]
    exact ⟨height_lt hz.1, c.source_eq n i ▸ (c.map n i).map_target hz.2⟩
  left_inv' v hv := by
    have ht : Fin.tail v ∈ (c.map n i).source := by rw [c.source_eq]; exact (ball_iff.mp hv).2
    rw [base_mk _ (interior hv).1 (interior hv).2, height_mk]
    simp only [clip_val (closed_iff.mp (ball_subset_closedBall hv)).1, (c.map n i).left_inv ht,
      Fin.cons_self_tail]
  right_inv' z hz := by
    rw [Fin.tail_cons, Fin.cons_zero, clip_coe, (c.map n i).right_inv hz.2, mk_base_height]

private theorem prism_continuous (n : ℕ) (i : c.cell n) :
    ContinuousOn (prism c n i) (closedBall 0 1) := by
  have ht : Continuous (Fin.tail : (Fin (n + 1) → ℝ) → (Fin n → ℝ)) :=
    continuous_pi fun j ↦ continuous_apply j.succ
  exact continuous_mk.comp_continuousOn
    (((c.continuousOn n i).comp ht.continuousOn (fun _ h ↦ (closed_iff.mp h).2)).prodMk
      (continuous_projIcc.comp (continuous_apply 0)).continuousOn)

private theorem prism_continuous_symm (n : ℕ) (i : c.cell n) :
    ContinuousOn (prism c n i).symm (prism c n i).target := by
  have ht : ContinuousOn (fun z ↦ (c.map n i).symm (base z)) (prism c n i).target :=
    (c.continuousOn_symm n i).comp (continuousOn_base.mono fun _ h ↦ h.1) (fun _ h ↦ h.2)
  rw [continuousOn_pi, Fin.forall_fin_succ]
  constructor
  · exact (continuous_subtypeVal.comp continuous_height).continuousOn
  · intro j
    simpa only [prism, PartialEquiv.coe_symm_mk, Fin.cons_succ, comp_def] using
      (continuous_apply j).comp_continuousOn ht

private def level (b : Bool) : J := if b then ⟨1, by norm_num⟩ else ⟨-1, by norm_num⟩

private def vertex (x : X) (b : Bool) : PartialEquiv (Fin 0 → ℝ) (Suspension X) where
  toFun _ := mk (x, level b)
  invFun _ := 0
  source := ball 0 1
  target := {mk (x, level b)}
  map_source' _ _ := rfl
  map_target' _ _ := mem_ball_self zero_lt_one
  left_inv' _ _ := Subsingleton.elim _ _
  right_inv' _ h := h.symm

private def cell : ℕ → Type u
  | 0 => ULift.{u} Bool
  | n + 1 => c.cell n

private def chart (x : X) : (n : ℕ) → cell c n → PartialEquiv (Fin n → ℝ) (Suspension X)
  | 0, b => vertex x b.down
  | n + 1, i => prism c n i

private theorem prism_target {n : ℕ} {i : c.cell n} {z : Suspension X}
    (hz : z ∈ prism c n i '' ball 0 1) :
    z ∈ cap 1 ∩ cap (-1) ∧ base z ∈ c.map n i '' ball 0 1 := by
  obtain ⟨v, hv, rfl⟩ := hz
  have ht := (prism c n i).map_source hv
  refine ⟨ht.1, ?_⟩
  rw [← c.source_eq n i, (c.map n i).image_source_eq_target]
  exact ht.2

omit [TopologicalSpace X] in
private theorem no_pole {x : X} {b : Bool} :
    mk (x, level b) ∉ cap 1 ∩ cap (-1) := by
  rw [mem_inter]
  cases b <;> simp [level]

private theorem disjoint_cells (x : X) :
    (univ : Set (Σ n, cell c n)).PairwiseDisjoint
      (fun ni ↦ chart c x ni.1 ni.2 '' ball 0 1) := by
  rintro ⟨n, i⟩ hn ⟨m, j⟩ hm hne
  clear hn hm
  apply disjoint_left.mpr
  intro z hz hw
  cases n <;> cases m
  · obtain ⟨v, _, rfl⟩ := hz
    obtain ⟨w, _, he⟩ := hw
    apply hne
    change ULift Bool at i j
    have hlevel : level j.down = level i.down := congrArg height he
    have h : j.down = i.down := by
      cases hi : i.down <;> cases hj : j.down <;>
        simp [hi, hj, level, Subtype.ext_iff] at hlevel ⊢ <;> norm_num at hlevel
    rw [show i = j from ULift.ext h.symm]
  · obtain ⟨v, _, rfl⟩ := hz
    exact no_pole (prism_target c (i := j) hw).1
  · obtain ⟨v, _, rfl⟩ := hw
    exact no_pole (prism_target c (i := i) hz).1
  · rename_i n m
    have hbase : (⟨n, i⟩ : Σ n, c.cell n) ≠ ⟨m, j⟩ := by
      intro e
      apply hne
      exact congrArg (fun p : Σ n, c.cell n ↦ (⟨p.1 + 1, p.2⟩ : Σ n, cell c n)) e
    exact disjoint_left.mp (c.pairwiseDisjoint' (mem_univ _) (mem_univ _) hbase)
      (prism_target c (i := i) hz).2 (prism_target c (i := j) hw).2

private theorem mem_prism {n : ℕ} {i : c.cell n} {x : X}
    (hx : x ∈ c.map n i '' closedBall 0 1) (s : J) :
    mk (x, s) ∈ prism c n i '' closedBall 0 1 := by
  obtain ⟨v, hv, rfl⟩ := hx
  refine ⟨Fin.cons (s : ℝ) v, ?_, ?_⟩
  · rw [closed_iff, Fin.cons_zero, Fin.tail_cons]
    exact ⟨s.property, hv⟩
  · simp only [prism, PartialEquiv.coe_mk, Fin.tail_cons, Fin.cons_zero, clip_coe]

private theorem boundary (x : X) (n : ℕ) (i : cell c n) :
    MapsTo (chart c x n i) (sphere 0 1)
      (⋃ (m < n) (j : cell c m), chart c x m j '' closedBall 0 1) := by
  intro v hv
  cases n with
  | zero =>
    have hv0 : v = 0 := Subsingleton.elim _ _
    rw [mem_sphere, hv0, dist_self] at hv
    exact (zero_ne_one hv).elim
  | succ n =>
    change mk (c.map n i (Fin.tail v), clip (v 0)) ∈ _
    simp only [mem_iUnion, exists_prop]
    have hclip := clip_val (closed_iff.mp (sphere_subset_closedBall hv)).1
    by_cases hl : v 0 = -1
    · refine ⟨0, Nat.succ_pos _, ULift.up false, 0, mem_closedBall_self zero_le_one, ?_⟩
      refine mk_eq_iff.mpr ⟨Subtype.ext ?_, Or.inr (Or.inl rfl)⟩
      exact (hclip.trans hl).symm
    by_cases hr : v 0 = 1
    · refine ⟨0, Nat.succ_pos _, ULift.up true, 0, mem_closedBall_self zero_le_one, ?_⟩
      refine mk_eq_iff.mpr ⟨Subtype.ext ?_, Or.inr (Or.inr rfl)⟩
      exact (hclip.trans hr).symm
    obtain ⟨K, hK⟩ := c.mapsTo' n i
    have ht := hK (tail_sphere hv hl hr)
    simp only [mem_iUnion, exists_prop] at ht
    obtain ⟨m, hmn, j, _, hmem⟩ := ht
    exact ⟨m + 1, Nat.succ_lt_succ hmn, j, mem_prism c (i := j) hmem _⟩

private theorem cover (x : X) :
    (⋃ (n : ℕ) (j : cell c n), chart c x n j '' closedBall 0 1) = univ := by
  apply eq_univ_of_forall
  intro z
  have h : base z ∈ ⋃ (n : ℕ) (j : c.cell n), c.map n j '' closedBall 0 1 := by
    rw [c.union']
    exact mem_univ _
  simp only [mem_iUnion] at h ⊢
  obtain ⟨n, j, hj⟩ := h
  exact ⟨n + 1, j, by simpa only [chart, mk_base_height] using mem_prism c (i := j) hj (height z)⟩

/-- Suspending a nonempty compact CW complex gives another CW complex, with the poles
as its two zero-cells. -/
theorem cwComplexSpace [Nonempty X] [CompactSpace X] [hX : CWComplexSpace X] :
    CWComplexSpace (Suspension X) := by
  have := hX.t2
  obtain ⟨c⟩ := hX.cw
  obtain ⟨x⟩ := ‹Nonempty X›
  have hfin := CWComplexes.cw_compact_finiteCells (hCW := c)
  refine ⟨inferInstance, ⟨CWComplex.mkFinite univ (cell c) (chart c x) ?_ ?_ ?_ ?_ ?_
    (disjoint_cells c x) (boundary c x) (cover c x)⟩⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp hfin.eventually_isEmpty_cell
    refine eventually_atTop.mpr ⟨N + 1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ n => exact hN n (by omega)
  · intro n
    cases n with
    | zero => exact inferInstanceAs (Finite (ULift.{u} Bool))
    | succ n => exact hfin.finite_cell n
  · intro n i
    cases n <;> rfl
  · intro n i
    cases n with
    | zero => exact continuous_const.continuousOn
    | succ n => exact prism_continuous c n i
  · intro n i
    cases n with
    | zero => exact continuous_const.continuousOn
    | succ n => exact prism_continuous_symm c n i

end TopologyByExample.Suspension

end
end _Consolidated_008

-- Source: CWFirstHomology/WedgeHomology.lean
section _Consolidated_009

/-!
# Rational acyclicity of a wedge with contractible coordinate neighborhoods

An open cover of the wedge is obtained by enlarging each summand by a contractible
neighborhood of the opposite basepoint. The added neighborhoods retract to their
basepoints, and their wedge is contractible. Mayer–Vietoris then gives vanishing
of positive-degree rational homology when both summands are rationally acyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Function Set Topology
open scoped unitInterval

universe u

namespace TopologyByExample

namespace WedgeAt

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
variable {x : X} {y : Y}

/-- The part of the wedge lying over `A` in the left summand and over `B` in the right one. -/
abbrev wedgeRegion (x : X) (y : Y) (A : Set X) (B : Set Y) : Set (WedgeAt X Y x y) :=
  (retractLeft ⁻¹' A) ∩ (retractRight ⁻¹' B)

/-- The left summand part of a region, included in the region. -/
def regionInl {A : Set X} {B : Set Y} (hy : y ∈ B) :
    C(A, wedgeRegion x y A B) := by
  refine ⟨fun (a : A) ↦ ⟨inl (x₀ := x) (y₀ := y) a.val, ?_⟩, ?_⟩
  · change retractLeft (inl (x₀ := x) (y₀ := y) a.val) ∈ A ∧
      retractRight (inl (x₀ := x) (y₀ := y) a.val) ∈ B
    rw [retractLeft_inl, retractRight_inl]
    exact ⟨a.property, hy⟩
  · exact (continuous_inl.comp continuous_subtypeVal).subtype_mk _

/-- The right summand part of a region, included in the region. -/
def regionInr {A : Set X} {B : Set Y} (hx : x ∈ A) :
    C(B, wedgeRegion x y A B) := by
  refine ⟨fun (b : B) ↦ ⟨inr (x₀ := x) (y₀ := y) b.val, ?_⟩, ?_⟩
  · change retractLeft (inr (x₀ := x) (y₀ := y) b.val) ∈ A ∧
      retractRight (inr (x₀ := x) (y₀ := y) b.val) ∈ B
    rw [retractLeft_inr, retractRight_inr]
    exact ⟨hx, b.property⟩
  · exact (continuous_inr.comp continuous_subtypeVal).subtype_mk _

/-- The retraction of a region onto its left part. -/
def regionLeft {A : Set X} {B : Set Y} : C(wedgeRegion x y A B, A) :=
  ⟨fun z ↦ ⟨retractLeft z.val, z.property.1⟩,
   continuous_retractLeft.comp continuous_subtypeVal |>.subtype_mk _⟩

/-- The retraction of a region onto its right part. -/
def regionRight {A : Set X} {B : Set Y} : C(wedgeRegion x y A B, B) :=
  ⟨fun z ↦ ⟨retractRight z.val, z.property.2⟩,
   continuous_retractRight.comp continuous_subtypeVal |>.subtype_mk _⟩

theorem regionInl_or_inr {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B)
    (z : wedgeRegion x y A B) :
    (∃ a : A, regionInl hy a = z) ∨ (∃ b : B, regionInr hx b = z) := by
  have hz : z.val ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
    rw [range_inl_union_range_inr]; trivial
  rcases hz with ⟨a, ha⟩ | ⟨b, hb⟩
  · have haA := z.property.1
    rw [mem_preimage, ← ha, retractLeft_inl] at haA
    exact Or.inl ⟨⟨a, haA⟩, Subtype.ext ha⟩
  · have hbB := z.property.2
    rw [mem_preimage, ← hb, retractRight_inr] at hbB
    exact Or.inr ⟨⟨b, hbB⟩, Subtype.ext hb⟩

/-- The wedge point, as a point of a region. -/
def regionGlue {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B) :
    wedgeRegion x y A B := regionInl hy ⟨x, hx⟩

theorem regionInr_base {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B) :
    regionInr hx ⟨y, hy⟩ = regionGlue hx hy :=
  Subtype.ext (inr_base.trans inl_base.symm)

/-- Paste homotopies of the two parts of a region that agree at the wedge point. -/
def regionPaste [T1Space X] [T1Space Y]
    {A : Set X} {B : Set Y} {Z : Type*} [TopologicalSpace Z]
    (hx : x ∈ A) (hy : y ∈ B) (F : C(I × A, Z)) (G : C(I × B, Z))
    (H : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩)) :
    C(I × wedgeRegion x y A B, Z) := by
  classical
  let L : Set (I × wedgeRegion x y A B) :=
    (fun p ↦ p.2.val) ⁻¹' range (inl (x₀ := x) (y₀ := y))
  let R : Set (I × wedgeRegion x y A B) :=
    (fun p ↦ p.2.val) ⁻¹' range (inr (x₀ := x) (y₀ := y))
  let f := fun p : I × wedgeRegion x y A B ↦ F (p.1, regionLeft p.2)
  let g := fun p : I × wedgeRegion x y A B ↦ G (p.1, regionRight p.2)
  have hf : Continuous f := F.continuous.comp
    (continuous_fst.prodMk (regionLeft.continuous.comp continuous_snd))
  have hg : Continuous g := G.continuous.comp
    (continuous_fst.prodMk (regionRight.continuous.comp continuous_snd))
  have hL : IsClosed L := (isClosedEmbedding_inl isClosed_singleton).isClosed_range.preimage
    (continuous_subtypeVal.comp continuous_snd)
  have hR : IsClosed R := (isClosedEmbedding_inr isClosed_singleton).isClosed_range.preimage
    (continuous_subtypeVal.comp continuous_snd)
  have hLR : L ∪ R = univ := by
    rw [← preimage_union, range_inl_union_range_inr, preimage_univ]
  let p := L.piecewise f g
  have hfg : ∀ q ∈ L ∩ R, f q = g q := by
    rintro ⟨t, z⟩ ⟨⟨a, ha⟩, ⟨b, hb⟩⟩
    change inl a = z.val at ha
    change inr b = z.val at hb
    obtain ⟨ha0, hb0⟩ := inl_eq_inr_iff.mp (ha.trans hb.symm)
    have hzl : regionLeft z = (⟨x, hx⟩ : A) := Subtype.ext (by
      change retractLeft z.val = x
      rw [← ha, retractLeft_inl, ha0])
    have hzr : regionRight z = (⟨y, hy⟩ : B) := Subtype.ext (by
      change retractRight z.val = y
      rw [← hb, retractRight_inr, hb0])
    simpa only [f, g, hzl, hzr] using H t
  refine ⟨p, ?_⟩
  rw [← continuousOn_univ, ← hLR]
  apply ContinuousOn.union_of_isClosed _ _ hL hR
  · exact hf.continuousOn.congr fun _ h ↦ piecewise_eq_of_mem L f g h
  · refine hg.continuousOn.congr fun q h ↦ ?_
    by_cases h' : q ∈ L
    · exact (piecewise_eq_of_mem L f g h').trans (hfg q ⟨h', h⟩)
    · exact piecewise_eq_of_notMem L f g h'

theorem regionPaste_inl [T1Space X] [T1Space Y]
    {A : Set X} {B : Set Y} {Z : Type*} [TopologicalSpace Z]
    (hx : x ∈ A) (hy : y ∈ B) (F : C(I × A, Z)) (G : C(I × B, Z))
    (H : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩)) (t : I) (a : A) :
    regionPaste hx hy F G H (t, regionInl hy a) = F (t, a) := by
  classical
  unfold regionPaste
  change (if _ then _ else _) = _
  split
  · have ha : regionLeft (regionInl (x := x) hy a) = a := by
      apply Subtype.ext
      exact retractLeft_inl a.val
    change F (t, regionLeft (regionInl hy a)) = F (t, a)
    rw [ha]
  · rename_i h
    exact (h (mem_range_self a.val)).elim

theorem regionPaste_inr [T1Space X] [T1Space Y]
    {A : Set X} {B : Set Y} {Z : Type*} [TopologicalSpace Z]
    (hx : x ∈ A) (hy : y ∈ B) (F : C(I × A, Z)) (G : C(I × B, Z))
    (H : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩)) (t : I) (b : B) :
    regionPaste hx hy F G H (t, regionInr hx b) = G (t, b) := by
  classical
  by_cases h : b.val = y
  · have hb : b = (⟨y, hy⟩ : B) := Subtype.ext h
    rw [hb, regionInr_base]
    exact (regionPaste_inl hx hy F G H t ⟨x, hx⟩).trans (H t)
  · have h' : inr (x₀ := x) (y₀ := y) b.val ∉ range inl :=
      fun ⟨_, he⟩ ↦ h (inl_eq_inr_iff.mp he).2
    unfold regionPaste
    change (if _ then _ else _) = _
    split
    · rename_i hr
      exact (h' hr).elim
    · have hb : regionRight (regionInr (y := y) hx b) = b := by
        apply Subtype.ext
        exact retractRight_inr b.val
      change G (t, regionRight (regionInr hx b)) = G (t, b)
      rw [hb]

/-- A contraction of a space onto a point that keeps the point fixed. -/
structure PointedContraction {T : Type*} [TopologicalSpace T] (p : T) where
  /-- The contraction. -/
  map : C(I × T, T)
  /-- At time zero everything is at the point. -/
  start : ∀ z, map (0, z) = p
  /-- At time one the map is the identity. -/
  finish : ∀ z, map (1, z) = z
  /-- The point stays fixed. -/
  fixed : ∀ t, map (t, p) = p

/-- The straight-line contraction of a space homeomorphic to a normed space. -/
def chartContraction {T E : Type*} [TopologicalSpace T] [NormedAddCommGroup E]
    [NormedSpace ℝ E] (p : T) (e : T ≃ₜ E) : PointedContraction p where
  map := ⟨fun z ↦ e.symm ((z.1 : ℝ) • e z.2 + (1 - (z.1 : ℝ)) • e p),
    e.symm.continuous.comp
      (((continuous_subtypeVal.comp continuous_fst).smul (e.continuous.comp continuous_snd)).add
        ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).smul
          continuous_const))⟩
  start z := by simp only [ContinuousMap.coe_mk, Icc.coe_zero, zero_smul, sub_zero, one_smul,
      zero_add, Homeomorph.symm_apply_apply]
  finish z := by simp only [ContinuousMap.coe_mk, Icc.coe_one, one_smul, sub_self, zero_smul,
      add_zero, Homeomorph.symm_apply_apply]
  fixed t := by
    change e.symm ((t : ℝ) • e p + (1 - (t : ℝ)) • e p) = p
    rw [← add_smul, add_sub_cancel, one_smul, e.symm_apply_apply]

/-- A region over the whole left summand and a contractible neighbourhood on the right is
homotopy equivalent to the left summand. -/
def regionHomotopyEquivLeft [T1Space X] [T1Space Y]
    {B : Set Y} (hy : y ∈ B) (H : PointedContraction (⟨y, hy⟩ : B)) :
    ContinuousMap.HomotopyEquiv (wedgeRegion x y univ B : Set (WedgeAt X Y x y)) X := by
  let S : Set (WedgeAt X Y x y) := wedgeRegion x y univ B
  let hx : x ∈ (univ : Set X) := mem_univ x
  let i : C(X, S) := (regionInl hy).comp ⟨fun a ↦ ⟨a, mem_univ a⟩, continuous_id.subtype_mk _⟩
  let r : C(S, X) := ⟨fun z ↦ retractLeft z.val, continuous_retractLeft.comp continuous_subtypeVal⟩
  let F : C(I × (univ : Set X), S) := (regionInl hy).comp ⟨Prod.snd, continuous_snd⟩
  let G : C(I × B, S) := (regionInr hx).comp H.map
  have hFG : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩) := by
    intro t
    change regionGlue hx hy = regionInr hx (H.map (t, ⟨y, hy⟩))
    rw [H.fixed, regionInr_base]
  refine
    { toFun := r
      invFun := i
      left_inv := ⟨{
        toFun := regionPaste hx hy F G hFG
        continuous_toFun := (regionPaste hx hy F G hFG).continuous
        map_zero_left := ?_
        map_one_left := ?_ }⟩
      right_inv := ?_ }
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]
      exact Subtype.ext (congrArg inl (retractLeft_inl a.val).symm)
    · rw [regionPaste_inr]
      change regionInr hx (H.map (0, b)) = _
      rw [H.start, regionInr_base]
      exact Subtype.ext (congrArg inl (retractLeft_inr b.val).symm)
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]; rfl
    · rw [regionPaste_inr]
      exact congrArg (regionInr hx) (H.finish b)
  · have hr : r.comp i = ContinuousMap.id X := ContinuousMap.ext retractLeft_inl
    rw [hr]

/-- Exchanging the two summands of a region. -/
def regionSwap {A : Set X} {B : Set Y} :
    (wedgeRegion x y A B : Set (WedgeAt X Y x y)) ≃ₜ
      (wedgeRegion y x B A : Set (WedgeAt Y X y x)) :=
  swapHomeomorph.subtype fun z ↦ by
    cases z <;> exact and_comm

theorem regionContractible [T1Space X] [T1Space Y]
    {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B)
    (HA : PointedContraction (⟨x, hx⟩ : A)) (HB : PointedContraction (⟨y, hy⟩ : B)) :
    ContractibleSpace (wedgeRegion x y A B : Set (WedgeAt X Y x y)) := by
  let S : Set (WedgeAt X Y x y) := wedgeRegion x y A B
  let F : C(I × A, S) := (regionInl hy).comp HA.map
  let G : C(I × B, S) := (regionInr hx).comp HB.map
  have hFG : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩) := by
    intro t
    change regionInl hy (HA.map (t, ⟨x, hx⟩)) = regionInr hx (HB.map (t, ⟨y, hy⟩))
    rw [HA.fixed, HB.fixed, regionInr_base]; rfl
  apply (contractible_iff_id_nullhomotopic S).2
  refine ⟨regionGlue hx hy, Nonempty.intro <| ContinuousMap.Homotopy.symm {
    toFun := regionPaste hx hy F G hFG
    continuous_toFun := (regionPaste hx hy F G hFG).continuous
    map_zero_left := ?_
    map_one_left := ?_ }⟩
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]
      exact congrArg (regionInl hy) (HA.start a)
    · rw [regionPaste_inr]
      exact (congrArg (regionInr hx) (HB.start b)).trans (regionInr_base hx hy)
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]
      exact congrArg (regionInl hy) (HA.finish a)
    · rw [regionPaste_inr]
      exact congrArg (regionInr hx) (HB.finish b)

theorem rationallyAcyclicSpace_of_open_cover {T : Type u} [TopologicalSpace T]
    [PathConnectedSpace T] {U V : Set T} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) [ContractibleSpace (U ∩ V : Set T)]
    (hUA : RationallyAcyclicSpace U) (hVA : RationallyAcyclicSpace V) :
    RationallyAcyclicSpace T := by
  open CWManifolds in
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have hsurj : Surjective (mayerVietorisOut ℚ U V n) := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    cases m with
    | zero => exact mayerVietorisOut_one_surjective_of_pathConnected_inter ℚ hU hV hUV
    | succ m =>
      intro z
      have : Subsingleton (SingularHomology ℚ (U ∩ V : Set T) (m + 1)) :=
        contractible_singularHomology_subsingleton ℚ (by omega)
      exact (mayerVietoris_exact_right ℚ hU hV hUV (m + 1) z).mp (Subsingleton.elim _ _)
  have := hUA.vanish n hn
  have := hVA.vanish n hn
  exact hsurj.subsingleton

/-- A wedge of rationally acyclic spaces is rationally acyclic if both basepoints
have open neighborhoods homeomorphic to real normed vector spaces. -/
theorem rationallyAcyclicSpace_of_charts [T1Space X] [T1Space Y]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (hX : RationallyAcyclicSpace X) (hY : RationallyAcyclicSpace Y)
    {A : Set X} {B : Set Y} (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (eA : A ≃ₜ E) (eB : B ≃ₜ F) : RationallyAcyclicSpace (WedgeAt X Y x y) := by
  let U := wedgeRegion x y univ B
  let V := wedgeRegion x y A univ
  have hU : IsOpen U := isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen V := (hA.preimage continuous_retractLeft).inter isOpen_univ
  have hUV : U ∪ V = univ := by
    apply eq_univ_of_forall
    intro z
    have hz : z ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
      rw [range_inl_union_range_inr]; trivial
    rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact Or.inl (by simp [U, wedgeRegion, hy])
    · exact Or.inr (by simp [V, wedgeRegion, hx])
  let cA := chartContraction (⟨x, hx⟩ : A) eA
  let cB := chartContraction (⟨y, hy⟩ : B) eB
  have hI : U ∩ V = wedgeRegion x y A B := by
    simp only [wedgeRegion, preimage_univ, subset_univ, inf_of_le_right, inf_of_le_left,
        inter_comm, U, V]
  have : ContractibleSpace (U ∩ V : Set (WedgeAt X Y x y)) :=
    hI ▸ regionContractible hx hy cA cB
  have : PathConnectedSpace X := hX.pathConnected
  have : PathConnectedSpace Y := hY.pathConnected
  have : PathConnectedSpace (WedgeAt X Y x y) :=
    ⟨inferInstance, (pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩).joined⟩
  exact rationallyAcyclicSpace_of_open_cover hU hV hUV
    ((CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv
      (regionHomotopyEquivLeft (x := x) hy cB)).2 hX)
    ((CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv
      (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA))).2 hY)

end WedgeAt

namespace CWManifolds

private theorem rp2_has_open_chart (x : RealProjectivePlane) :
    ∃ A : Set RealProjectivePlane, IsOpen A ∧ x ∈ A ∧
      Nonempty (A ≃ₜ EuclideanSpace ℝ (Fin 2)) := by
  let p := rp2OpenUHomeomorph.symm 0
  obtain ⟨f, hf⟩ := realProjectivePlane_homogeneous.out x p.val
  refine ⟨f ⁻¹' rp2OpenU, isOpen_rp2OpenU.preimage f.continuous, ?_, ?_⟩
  · rw [mem_preimage, hf]
    exact p.property
  · exact ⟨(f.subtype fun _ ↦ Iff.rfl).trans rp2OpenUHomeomorph⟩

/-- Two projective planes joined at a point have zero reduced rational homology. -/
theorem realProjectivePlaneWedge_rationallyAcyclic (x y : RealProjectivePlane) :
    RationallyAcyclicSpace (WedgeAt RealProjectivePlane RealProjectivePlane x y) := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  obtain ⟨A, hA, hx, ⟨eA⟩⟩ := rp2_has_open_chart x
  obtain ⟨B, hB, hy, ⟨eB⟩⟩ := rp2_has_open_chart y
  exact WedgeAt.rationallyAcyclicSpace_of_charts
    realProjectivePlane_rationallyAcyclic realProjectivePlane_rationallyAcyclic hA hB hx hy eA eB

end CWManifolds

end TopologyByExample

end
end _Consolidated_009

-- Source: CWFirstHomology/Periods.lean
section _Consolidated_010

/-!
# Integer periods and the fixed-point property

On small open sets an integer-valued additive function on paths has a primitive
when it vanishes on small loops. A partition of unity averages these primitives.
The average is continuous modulo integers, so the global lifting theorem supplies
a single integer adjustment. On each small open set this differs locally from
the original primitive by a constant. All loop periods therefore vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

universe u

variable {X : Type u} [TopologicalSpace X]

open Path.Homotopic

/-- An integer-valued additive function on homotopy classes of paths. -/
structure Period (X : Type u) [TopologicalSpace X] where
  /-- The value of a path. -/
  val : ∀ {x y : X}, Path.Homotopic.Quotient x y → ℤ
  /-- Following one path by another adds the values. -/
  trans : ∀ {x y z : X} (p : Path.Homotopic.Quotient x y) (q : Path.Homotopic.Quotient y z),
    val (p.trans q) = val p + val q

namespace Period

variable (c : Period X)

private theorem refl (x : X) : c.val (.refl x) = 0 := by
  have h := c.trans (.refl x) (.refl x)
  rw [Quotient.refl_trans] at h
  omega

private theorem symm {x y : X} (p : Path.Homotopic.Quotient x y) :
    c.val p.symm = - c.val p := by
  have h := c.trans p p.symm
  rw [Quotient.trans_symm, c.refl] at h
  omega

/-- A primitive for a period on a subset. -/
def Primitive (U : Set X) (f : X → ℤ) : Prop :=
  ∀ {x y : X} (γ : Path x y), (∀ t, γ t ∈ U) → c.val (.mk γ) = f y - f x

private theorem local_primitive [LocallyPathConnectedSpace X] (x : X)
    (h : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → γ.Homotopic (Path.refl y)) :
    ∃ U : Set X, ∃ f, IsOpen U ∧ x ∈ U ∧ c.Primitive U f := by
  classical
  obtain ⟨U, ho, hx, hloop⟩ := h
  let f : X → ℤ := fun y ↦ if h : JoinedIn U x y then c.val (.mk h.somePath) else 0
  refine ⟨pathComponentIn U x, f, ho.pathComponentIn _, mem_pathComponentIn_self hx, ?_⟩
  intro y z γ hγ
  have hy : JoinedIn U x y := by
    change y ∈ pathComponentIn U x
    simpa only [Path.source] using hγ 0
  have hz : JoinedIn U x z := by
    change z ∈ pathComponentIn U x
    simpa only [Path.target] using hγ 1
  have ht : ∀ t, ((hy.somePath.trans γ).trans hz.somePath.symm) t ∈ U := by
    rw [← range_subset_iff, Path.trans_range, Path.trans_range, Path.symm_range]
    exact union_subset (union_subset (range_subset_iff.mpr hy.somePath_mem)
      (range_subset_iff.mpr fun t ↦ pathComponentIn_subset (hγ t)))
      (range_subset_iff.mpr hz.somePath_mem)
  have he : c.val (.mk ((hy.somePath.trans γ).trans hz.somePath.symm)) =
      c.val (.mk (Path.refl x)) := congrArg c.val (Quotient.eq.mpr (hloop _ _ ht))
  rw [Quotient.mk_trans, Quotient.mk_trans, Quotient.mk_symm, Quotient.mk_refl,
    c.trans, c.trans, c.symm, c.refl] at he
  simp only [f, dite_eq_left hy, dite_eq_left hz]
  omega

private theorem locally_constant_difference [LocallyPathConnectedSpace X]
    {U V : Set X} {f g : X → ℤ} (hU : IsOpen U) (hV : IsOpen V)
    (hf : c.Primitive U f) (hg : c.Primitive V g) {x : X} (hx : x ∈ U ∩ V) :
    ∀ᶠ y in 𝓝 x, f y - g y = f x - g x := by
  filter_upwards [((hU.inter hV).pathComponentIn x).mem_nhds (mem_pathComponentIn_self hx)]
    with y hy
  obtain ⟨γ, hγ⟩ := hy
  have := hf γ (fun t ↦ (hγ t).1)
  have := hg γ (fun t ↦ (hγ t).2)
  omega

private theorem average [LocallyPathConnectedSpace X] [T2Space X] [CompactSpace X]
    (U : X → Set X) (f : X → X → ℤ) (ho : ∀ x, IsOpen (U x)) (hm : ∀ x, x ∈ U x)
    (hf : ∀ x, c.Primitive (U x) (f x)) : ∃ p : X → ℝ, ∀ x, Branch p (U x) (f x) := by
  classical
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  obtain ⟨w, hw⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ
    (fun i : s ↦ U i) (fun i ↦ ho i) (by simpa only [iUnion_subtype] using hs)
  refine ⟨fun y ↦ ∑ i : s, w i y * (f i y : ℝ), fun x y hy ↦ ?_⟩
  have he : (fun z ↦ (∑ i : s, w i z * (f i z : ℝ)) - (f x z : ℝ)) =
      (fun z ↦ ∑ i : s, w i z * ((f i z : ℝ) - f x z)) := by
    ext z
    have hw' := w.sum_eq_one (mem_univ z)
    rw [finsum_eq_sum_of_fintype] at hw'
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hw', one_mul]
  rw [he]
  refine tendsto_finsetSum (f := fun i z ↦ w i z * ((f i z : ℝ) - f x z))
    (a := fun i ↦ w i y * ((f i y : ℝ) - f x y)) _ ?_
  intro i _
  change ContinuousAt (fun z ↦ w i z * ((f i z : ℝ) - f x z)) y
  by_cases hi : y ∈ tsupport (w i)
  · apply ((w i).continuous.continuousAt.mul
      (continuousAt_const (y := ((f i y - f x y : ℤ) : ℝ)))).congr
    filter_upwards [c.locally_constant_difference (ho i) (ho x) (hf i) (hf x) ⟨hw i hi, hy⟩]
      with z hz
    simp only [← hz, Int.cast_sub, Pi.mul_apply]
  · apply (continuousAt_const (y := (0 : ℝ))).congr
    filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hi] with z hz
    simp only [hz, Pi.zero_apply, zero_mul]

private theorem val_cast {a b a' b' : X} (γ : Path a b) (ha : a' = a) (hb : b' = b) :
    c.val (.mk (γ.cast ha hb)) = c.val (.mk γ) := by
  subst a' b'
  rfl

/-- An integer period with local primitives is globally exact under the
path intersection condition. -/
theorem exact_of_small_loops [LocallyPathConnectedSpace X] [T2Space X] [CompactSpace X]
    (hX : PathOverlap X) (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → γ.Homotopic (Path.refl y)) :
    ∃ k, c.Primitive univ k := by
  choose U f ho hm hf using fun x ↦ c.local_primitive x (h x)
  obtain ⟨p, hp⟩ := c.average U f ho hm hf
  obtain ⟨k, hk⟩ := global_branch hX p (fun x ↦ ⟨f x, hp x x (hm x)⟩)
  refine ⟨k, ?_⟩
  intro a b γ _
  let g : I → ℤ := fun t ↦ c.val (.mk (γ.subpath 0 t)) - k (γ t)
  have hg : IsLocallyConstant g := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro t
    let x := γ t
    have hn := γ.continuous.continuousAt (x := t)
    have hm' := ordConnectedComponent_mem_nhds.mpr (hn ((ho x).mem_nhds (hm x)))
    filter_upwards [hm',
      hn.eventually (branch_difference (hp x x (hm x)) hk.continuousAt)] with s hs he
    have hseg : ∀ r, γ.subpath t s r ∈ U x := by
      rw [← range_subset_iff, Path.range_subpath]
      exact image_subset_iff.mpr hs
    have ht' := c.trans (.mk (γ.subpath 0 t)) (.mk (γ.subpath t s))
    rw [mk_subpath_trans_mk_subpath, hf x _ hseg] at ht'
    dsimp only [x, g] at *
    omega
  have he := hg.apply_eq_of_preconnectedSpace 1 0
  dsimp only [g] at he
  rw [Path.subpath_zero_one, c.val_cast, Path.subpath_self, Quotient.mk_refl, c.refl,
    γ.source, γ.target] at he
  omega

end Period

end TopologyByExample.CWFirstHomology

end
end _Consolidated_010

-- Source: CWFirstHomology/Obstruction.lean
section _Consolidated_011

/-!
# First homology of compact CW complexes with the fixed-point property

An integer character of the fundamental group defines an integer period by
closing paths up at the basepoint. The path intersection condition forces
all these characters to vanish. For a compact connected CW complex, finite
generation then makes the abelianization finite. The degree-one Hurewicz
theorem identifies this group with integral first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

universe u

variable {X : Type u} [TopologicalSpace X]

open CWComplexes Path.Homotopic

private theorem finite_of_characters {G : Type*} [CommGroup G] [Group.FG G]
    (h : ∀ f : G →* Multiplicative ℤ, ∀ a : G, f a = 1) : Finite G := by
  obtain ⟨ι, j, _, _, p, hp, e, ⟨E⟩⟩ := CommGroup.equiv_free_prod_prod_multiplicative_zmod G
  have hj : IsEmpty j := by
    refine ⟨fun i ↦ ?_⟩
    let f := (Pi.evalMonoidHom (fun _ : j ↦ Multiplicative ℤ) i).comp
      ((MonoidHom.fst _ _).comp E.toMonoidHom)
    obtain ⟨a, ha⟩ := E.surjective (fun _ ↦ Multiplicative.ofAdd 1, 1)
    have he : (E a).1 i = 1 := h f a
    rw [ha] at he
    exact one_ne_zero (congrArg Multiplicative.toAdd he : (1 : ℤ) = 0)
  have (i : ι) : NeZero (p i ^ e i) := ⟨pow_ne_zero _ (hp i).ne_zero⟩
  exact Finite.of_injective _ E.injective

private def closePath (x : X) (p : ∀ y : X, Path.Homotopic.Quotient x y)
    {a b : X} (q : Path.Homotopic.Quotient a b) : FundamentalGroup X x :=
  FundamentalGroup.fromPath (((p a).trans q).trans (p b).symm)

private theorem closePath_trans (x : X) (p : ∀ y : X, Path.Homotopic.Quotient x y)
    {a b d : X} (q : Path.Homotopic.Quotient a b) (r : Path.Homotopic.Quotient b d) :
    closePath x p (q.trans r) = closePath x p r * closePath x p q := by
  change FundamentalGroup.fromPath _ = FundamentalGroup.fromPath
    ((((p a).trans q).trans (p b).symm).trans (((p b).trans r).trans (p d).symm))
  have h : (p b).symm.trans ((p b).trans (r.trans (p d).symm)) = r.trans (p d).symm := by
    rw [← Quotient.trans_assoc, Quotient.symm_trans, Quotient.refl_trans]
  simp only [Quotient.trans_assoc, h]

/-- The path intersection condition kills every integer character of the
fundamental group of a compact connected CW complex. -/
theorem character_trivial [h : CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X]
    (hX : PathOverlap X) (x : X) (f : FundamentalGroup X x →* Multiplicative ℤ)
    (a : FundamentalGroup X x) : f a = 1 := by
  classical
  let : Nonempty X := ⟨x⟩
  let := h.t2
  let : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  let : LocallyPathConnectedSpace X := cw_locallyPathConnected
  let p : ∀ y : X, Path.Homotopic.Quotient x y :=
    fun y ↦ if he : y = x then he ▸ Path.Homotopic.Quotient.refl x
      else .mk (PathConnectedSpace.somePath x y)
  have hp : p x = .refl x := by simp only [dite_eq_ite, ↓reduceIte, p]
  let c : Period X := {
    val := fun q ↦ (f (closePath x p q)).toAdd
    trans := by
      intro u v w q r
      rw [closePath_trans, map_mul, mul_comm]
      rfl }
  obtain ⟨k, hk⟩ := c.exact_of_small_loops hX small_loops
  suffices ht : ∀ q : Path.Homotopic.Quotient x x, c.val q = 0 by
    have he : closePath x p a.toPath = a := by
      unfold closePath
      rw [hp, Quotient.refl_trans]
      change FundamentalGroup.fromPath (a.toPath.trans (.refl x)) = a
      rw [Quotient.trans_refl]
    have hz : (f (closePath x p a.toPath)).toAdd = 0 := ht _
    rw [he] at hz
    exact congrArg Multiplicative.ofAdd hz
  intro q
  induction q using Path.Homotopic.Quotient.ind with
  | mk γ => exact (hk γ (fun _ ↦ trivial)).trans (sub_self _)

variable [CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X]

/-- A compact connected CW complex satisfying the path intersection condition
has finite first integral homology. -/
theorem finite_firstHomology [Nonempty X] (hX : PathOverlap X) :
    Finite (SingularHomology ℤ X 1) := by
  let : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  let x := Classical.arbitrary X
  have := cw_compact_finitelyGeneratedFundamentalGroup.out x
  have : Group.FG (Group.Abelianization (FundamentalGroup X x)) :=
    Group.fg_of_surjective (Group.Abelianization.surjective_of _)
  have : Finite (Group.Abelianization (FundamentalGroup X x)) := by
    apply finite_of_characters
    intro f a
    obtain ⟨b, rfl⟩ := Group.Abelianization.surjective_of _ a
    exact character_trivial hX x (f.comp Group.Abelianization.of) b
  exact Finite.of_surjective _ (Multiplicative.toAdd.surjective.comp (hurewiczH1 x).surjective)

omit [PreconnectedSpace X] in
/-- A compact CW complex with the fixed-point property satisfies the path
intersection condition. -/
theorem pathOverlap_of_fixedPointProperty [FixedPointProperty X] : PathOverlap X := by
  let : T2Space X := CWComplexSpace.t2
  let : LocallyPathConnectedSpace X := cw_locallyPathConnected
  intro U V hU hV hc x y p q
  exact joinedIn_inter_of_cover hU hV hc p q

/-- A compact connected CW complex with the fixed-point property has finite
first integral homology. -/
theorem finite_firstHomology_of_fixedPointProperty [FixedPointProperty X] :
    Finite (SingularHomology ℤ X 1) := by
  obtain ⟨x, _⟩ := FixedPointProperty.out (id : X → X) continuous_id
  have : Nonempty X := ⟨x⟩
  exact finite_firstHomology pathOverlap_of_fixedPointProperty

/-- An infinite first integral homology group forces a circle retract. -/
theorem circle_retract_of_infinite_firstHomology [Infinite (SingularHomology ℤ X 1)] :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  have : Nonempty X := by
    by_contra! h
    have : Subsingleton (SingularHomology ℤ X 1) := isEmpty_singularHomology_subsingleton ℤ 1
    exact _root_.not_finite (SingularHomology ℤ X 1)
  let : T2Space X := CWComplexSpace.t2
  let : LocallyPathConnectedSpace X := cw_locallyPathConnected
  by_contra h
  apply Infinite.not_finite (α := (SingularHomology ℤ X 1))
  apply finite_firstHomology
  intro U V hU hV hUV x y p q
  exact by_contra fun hn ↦ h (circle_retract_of_not_joinedIn_inter hU hV hUV p q hn)

/-- Borsuk's circle-retraction obstruction for compact connected CW complexes.
Nonzero first rational homology gives a circle retract. -/
theorem circle_retract_of_nontrivial_rationalH1 [Nontrivial (SingularHomology ℚ X 1)] :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  have : Infinite (SingularHomology ℤ X 1) :=
    ⟨fun h ↦ not_subsingleton (SingularHomology ℚ X 1) (rational_subsingleton_of_finite 1)⟩
  exact circle_retract_of_infinite_firstHomology

/-- Positive first Betti number obstructs the fixed-point property. -/
theorem not_fixedPointProperty_of_nontrivial_rationalH1
    [Nontrivial (SingularHomology ℚ X 1)] : ¬FixedPointProperty X := by
  intro h
  have := finite_firstHomology_of_fixedPointProperty (X := X)
  exact not_subsingleton (SingularHomology ℚ X 1) (rational_subsingleton_of_finite (X := X) 1)

/-- Under the fixed-point property, torsion-free homology forces trivial first homology. -/
theorem trivial_firstHomology [h : TorsionFreeHomologySpace X] [FixedPointProperty X] :
    TrivialFirstHomologySpace X := by
  have := finite_firstHomology_of_fixedPointProperty (X := X)
  have hz (c : SingularHomology ℤ X 1) : c = 0 :=
    h.out 1 c _ (addOrderOf_pos c).ne' (addOrderOf_nsmul_eq_zero c)
  exact ⟨⟨fun a b ↦ (hz a).trans (hz b).symm⟩⟩

/-- Under the fixed-point property, an abelian fundamental group must be finite. -/
theorem finite_fundamentalGroup [AbelianFundamentalGroupSpace X] [FixedPointProperty X] :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have : Nonempty X := ⟨x⟩
  let : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  have := finite_firstHomology_of_fixedPointProperty (X := X)
  exact Finite.of_injective _ (Multiplicative.toAdd.injective.comp
    (abelianFundamentalGroupMulEquivH1 x).injective)

omit [PreconnectedSpace X] in
/-- Rational acyclicity likewise forces an abelian fundamental group to be finite. -/
theorem finite_fundamentalGroup_of_rationallyAcyclic
    [AbelianFundamentalGroupSpace X] [RationallyAcyclicSpace X] :
    FiniteFundamentalGroupSpace X := by
  have := cw_compact_finitelyGeneratedFundamentalGroup (X := X)
  exact FiniteT0.finiteFundamentalGroup_of_rationallyAcyclic_of_abelian_of_fg

end TopologyByExample.CWFirstHomology

end
end _Consolidated_011
