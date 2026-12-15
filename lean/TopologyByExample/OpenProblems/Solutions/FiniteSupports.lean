/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.CWWedgeLandmarks
import TopologyByExample.Theorems.CWLocalContraction
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Preserving based homotopy classes in ultraconnected extensions

Adjoin to a compact path-connected CW complex X a point for each finite
subset F. Every neighbourhood of this point must contain F and the new
points corresponding to all subsets of F. The union of two supports
provides a common specialization. Every compact subset of the extension
uses only finitely many supports.

The key fact is that a finite subset of X can be moved to a prescribed
basepoint by a map homotopic to the identity relative to the basepoint.
Move one point at a time, using a local contraction followed by a path
and cutting off the time parameter outside a neighbourhood of the point.
Thus any proposed homotopy in the extension can be sent back to X by
collapsing the finitely many supports occurring in it. This proves
injectivity on all homotopy groups.

For a hyperconnected variant, adjoin an uncountable set and require every
nonempty open set to contain all but countably many added points. Compact
sets again contain only finitely many new points, which can now be
retracted to the basepoint without changing X.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.FiniteSupports

open FrontierMined

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- On each compact set we can map back to X, with the composite on X
homotopic to the identity while fixing the chosen basepoint. -/
private def Returns (i : C(X, Y)) : Prop :=
  ∀ b : X, ∀ K : Set Y, IsCompact K → ∃ r : Y → X, ContinuousOn r K ∧
    ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ ∀ x, r (i x) = f x

private theorem reflects {i : C(X, Y)} (hi : Returns i)
    {A : Type} [TopologicalSpace A] [CompactSpace A] {S : Set A}
    {u v : C(A, X)} {b : X} (hu : ∀ x ∈ S, u x = b) (hv : ∀ x ∈ S, v x = b)
    (h : (i.comp u).HomotopicRel (i.comp v) S) : u.HomotopicRel v S := by
  obtain ⟨H⟩ := h
  obtain ⟨r, hr, f, ⟨F⟩, he⟩ := hi b _ (isCompact_range H.continuous)
  have pre (w : C(A, X)) (hw : ∀ x ∈ S, w x = b) : w.HomotopicRel (f.comp w) S := by
    exact ⟨{
      toContinuousMap := ⟨fun p ↦ F (p.1, w p.2),
        F.continuous.comp (continuous_fst.prodMk (w.continuous.comp continuous_snd))⟩
      map_zero_left := fun x ↦ F.map_zero_left (w x)
      map_one_left := fun x ↦ F.map_one_left (w x)
      prop' := fun t x hx ↦ F.prop' t _ (hw _ hx) }⟩
  refine (pre u hu).trans (ContinuousMap.HomotopicRel.trans ?_ (pre v hv).symm)
  exact ⟨{
    toContinuousMap := ⟨fun p ↦ r (H p),
      hr.comp_continuous H.continuous (fun p ↦ mem_range_self p)⟩
    map_zero_left := fun x ↦ (congrArg r (H.map_zero_left x)).trans (he (u x))
    map_one_left := fun x ↦ (congrArg r (H.map_one_left x)).trans (he (v x))
    prop' := fun t x hx ↦ (congrArg r (H.prop' t x hx)).trans (he (u x)) }⟩

private theorem fundamental {i : C(X, Y)} (hi : Returns i) (b : X) :
    Function.Injective (FundamentalGroup.map i b) := by
  have paths (p q : Path.Homotopic.Quotient b b)
      (he : p.map i = q.map i) : p = q := by
    revert he
    refine Quotient.inductionOn₂ p q fun u v h ↦ ?_
    have ends (w : Path b b) : ∀ t ∈ ({0, 1} : Set I), w.toContinuousMap t = b := by
      rintro _ (rfl | h)
      · exact w.source
      · rw [mem_singleton_iff.mp h]
        exact w.target
    exact Path.Homotopic.Quotient.eq.mpr
      (reflects hi (ends u) (ends v) (Path.Homotopic.Quotient.exact h))
  intro p q h
  exact congrArg FundamentalGroup.fromPath (paths p.toPath q.toPath
    (congrArg FundamentalGroup.toPath h))

private theorem nonabelian {i : C(X, Y)} (hi : Returns i)
    (h : ¬AbelianFundamentalGroupSpace X) : ¬AbelianFundamentalGroupSpace Y := by
  intro he
  apply h
  refine ⟨fun b u v ↦ fundamental hi b ?_⟩
  rw [map_mul, map_mul, he.out]

private theorem torsion {i : C(X, Y)} (hi : Returns i)
    (h : ¬TorsionFreeFundamentalGroupSpace X) : ¬TorsionFreeFundamentalGroupSpace Y := by
  intro he
  apply h
  refine ⟨fun b u n hn hu ↦ fundamental hi b ?_⟩
  rw [map_one]
  exact he.out _ _ _ hn (by rw [← map_pow, hu, map_one])

private theorem higher {i : C(X, Y)} (hi : Returns i)
    (h : ¬AsphericalSpace X) : ¬AsphericalSpace Y := by
  intro he
  apply h
  refine ⟨fun b n hn ↦ ⟨fun p q ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ p q fun u v ↦ Quotient.sound ?_
  let lift (w : GenLoop (Fin n) X b) : GenLoop (Fin n) Y (i b) :=
    ⟨i.comp w.val, fun t ht ↦ congrArg i (w.property t ht)⟩
  have eq := (he.out (i b) n hn).elim
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (i b)) (lift u))
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (i b)) (lift v))
  exact reflects hi u.property v.property (Quotient.exact eq)


private theorem move [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b x : X) : ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ f x = b := by
  classical
  by_cases h : x = b
  · exact ⟨_, .refl _, h⟩
  obtain ⟨V, hV, hv, hc⟩ := hl x Set.univ Filter.univ_mem
  let inc : C(V, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hn : inc.Nullhomotopic := hc.comp_right ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨a, ⟨H⟩⟩ := hn
  obtain ⟨p⟩ := PathConnectedSpace.joined a b
  let G : inc.Homotopy (ContinuousMap.const V b) := H.trans p.toHomotopyConst
  obtain ⟨K, hk, hkc, hs⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem hv (isClosed_singleton.isOpen_compl.mem_nhds (show x ∉ {b} from h)))
  obtain ⟨φ, hφ, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular x (interior K)ᶜ
    isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hk))
  let τ (z : I × X) := z.1 * unitInterval.symm (φ z.2)
  have hτ : Continuous τ :=
    continuous_fst.mul (unitInterval.continuous_symm.comp (hφ.comp continuous_snd))
  let g (z : I × X) : X := if hy : z.2 ∈ K then G (τ z, ⟨z.2, (hs hy).1⟩) else z.2
  have hg : Continuous g := by
    let A := (Prod.snd : I × X → X) ⁻¹' K
    let B := (Prod.snd : I × X → X) ⁻¹' (interior K)ᶜ
    have hA : ContinuousOn g A := by
      refine continuousOn_iff_continuous_domRestrict.mpr ?_
      let m : A → V := fun z ↦ ⟨z.val.2, (hs z.property).1⟩
      have hm : Continuous m := continuous_subtypeVal.snd.subtype_mk _
      refine (G.continuous.comp ((hτ.comp continuous_subtypeVal).prodMk hm)).congr ?_
      intro z
      change G (τ z.val, m z) = g z.val
      unfold g
      rw [dite_eq_left (show z.val.2 ∈ K from z.property)]
    have hB : ContinuousOn g B := by
      apply continuous_snd.continuousOn.congr
      intro z hz
      unfold g
      split
      · have ht : φ z.2 = 1 := h₁ hz
        simp only [τ, ht, unitInterval.symm_one, mul_zero]
        exact G.map_zero_left _
      · rfl
    have he : A ∪ B = univ := eq_univ_of_forall fun z ↦
      (em (z.2 ∈ interior K)).imp (fun h ↦ show z.2 ∈ K from interior_subset h) id
    have hh := hA.union_of_isClosed hB (hkc.preimage continuous_snd)
      (isOpen_interior.isClosed_compl.preimage continuous_snd)
    exact continuousOn_univ.mp (he ▸ hh)
  let f : C(X, X) := ⟨fun y ↦ g (1, y), hg.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨f, ⟨{
    toContinuousMap := ⟨g, hg⟩
    map_zero_left := ?_
    map_one_left := fun _ ↦ rfl
    prop' := ?_ }⟩, ?_⟩
  · intro y
    change g (0, y) = y
    unfold g
    split
    · simp only [τ, zero_mul]
      exact G.map_zero_left _
    · rfl
  · intro t y hy
    have ey : y = b := hy
    subst y
    change g (t, b) = b
    unfold g
    exact dite_eq_right (show b ∉ K from fun hb ↦ (hs hb).2 rfl)
  · change g (1, x) = b
    simp only [g, dite_eq_left (mem_of_mem_nhds hk), τ, h₀, unitInterval.symm_zero, mul_one]
    exact G.map_one_left _

private theorem collapse [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b : X) {S : Set X} (hs : S.Finite) :
    ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ ∀ x ∈ S, f x = b := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, .refl _, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨f, hf, he⟩ := ih
    obtain ⟨g, ⟨H⟩, hg⟩ := move hl b (f x)
    have hb : f b = b := (hf.fst_eq_snd (mem_singleton b)).symm
    have hgb : g b = b := (H.fst_eq_snd (mem_singleton b)).symm
    refine ⟨g.comp f, hf.trans ⟨{
      toHomotopy := H.toHomotopy.compContinuousMap f
      prop' := ?_ }⟩, ?_⟩
    · rintro t _ rfl
      exact H.prop' t _ hb
    · rintro y (rfl | hy)
      · exact hg
      · exact (congrArg g (he _ hy)).trans hgb


private inductive Lower (X : Type)
  | old (x : X)
  | add (s : Finset X)

namespace Lower

private instance : TopologicalSpace (Lower X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ s, add s ∈ U →
    (∀ x ∈ s, old x ∈ U) ∧ ∀ t ⊆ s, add t ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨fun _ _ ↦ trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter A B ha hb := ⟨ha.1.inter hb.1, fun s h ↦
    ⟨fun x hx ↦ ⟨(ha.2 s h.1).1 x hx, (hb.2 s h.2).1 x hx⟩,
      fun t ht ↦ ⟨(ha.2 s h.1).2 t ht, (hb.2 s h.2).2 t ht⟩⟩⟩
  isOpen_sUnion A ha := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ha U hu).1
    · rintro s ⟨U, hu, hs⟩
      obtain ⟨h, k⟩ := (ha U hu).2 _ hs
      exact ⟨fun x hx ↦ mem_sUnion.mpr ⟨_, hu, h x hx⟩,
        fun t ht ↦ mem_sUnion.mpr ⟨_, hu, k t ht⟩⟩

private def inc : C(X, Lower X) := ⟨old, continuous_def.mpr fun _ h ↦ h.1⟩

private def supp : Lower X → Finset X
  | old x => {x}
  | add s => s

private theorem spec {z : Lower X} {s} (hs : supp z ⊆ s) : z ⤳ add s := by
  refine specializes_iff_forall_open.mpr fun U hu h ↦ ?_
  cases z with
  | old x => exact (hu.2 s h).1 _ (hs (Finset.mem_singleton_self x))
  | add t => exact (hu.2 s h).2 t hs

private instance : UltraconnectedSpace (Lower X) := by
  classical
  exact ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨add (supp x ∪ supp y), spec Finset.subset_union_left, spec Finset.subset_union_right⟩

private def basic (V : Set X) (s : Finset X) : Set (Lower X) :=
  {z | match z with
    | old x => x ∈ V
    | add t => t ⊆ s}

private theorem basic_open {V : Set X} {s : Finset X} (hv : IsOpen V) (hs : ↑s ⊆ V) :
    IsOpen (basic V s) :=
  ⟨hv, fun _ ht ↦ ⟨fun _ hx ↦ hs (ht hx), fun _ hu ↦ Finset.Subset.trans hu ht⟩⟩

private theorem bound {K : Set (Lower X)} (hk : IsCompact K) :
    ∃ S : Set X, S.Finite ∧ ∀ s, add s ∈ K → ↑s ⊆ S := by
  have hc : K ⊆ ⋃ s, basic Set.univ s := by
    intro z _
    refine mem_iUnion.mpr ⟨supp z, ?_⟩
    cases z with
    | old _ => trivial
    | add _ => exact Finset.Subset.refl _
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ (fun _ ↦ basic_open isOpen_univ (subset_univ _)) hc
  refine ⟨⋃ s ∈ F, (s : Set X), F.finite_toSet.biUnion (fun s _ ↦ s.finite_toSet), ?_⟩
  intro s hs x hx
  obtain ⟨t, ht, hst⟩ := mem_iUnion₂.mp (hF hs)
  exact mem_iUnion₂.mpr ⟨t, ht, (show s ⊆ t from hst) hx⟩

private theorem returns [CompactSpace X] [PathConnectedSpace X] [T2Space X]
    (hl : LocallyContractibleSpace X) : Returns (inc : C(X, Lower X)) := by
  intro b K hk
  obtain ⟨S, hs, hS⟩ := bound hk
  obtain ⟨f, hf, he⟩ := collapse hl b hs
  let r : Lower X → X
    | old x => f x
    | add _ => b
  refine ⟨r, continuousOn_iff.mpr ?_, f, hf, fun _ ↦ rfl⟩
  intro z hz U hu h
  have ho := hu.preimage f.continuous
  cases z with
  | old x =>
    refine ⟨old '' (f ⁻¹' U), ?_, mem_image_of_mem old (show x ∈ f ⁻¹' U from h), ?_⟩
    · constructor
      · rwa [preimage_image_eq _ (show Function.Injective (@old X) from fun _ _ e ↦ old.inj e)]
      · simp
    · rintro _ ⟨⟨y, hy, rfl⟩, _⟩
      exact hy
  | add s =>
    change b ∈ U at h
    have hp : ↑s ⊆ f ⁻¹' U := fun x hx ↦ (show f x ∈ U by rw [he _ (hS _ hz hx)]; exact h)
    refine ⟨_, basic_open ho hp, Finset.Subset.refl _, ?_⟩
    rintro (y | t) ht
    · exact ht.1
    · exact h

end Lower


private inductive Upper (X : Type)
  | old (x : X)
  | add (r : ℝ)

namespace Upper

private instance : TopologicalSpace (Upper X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (U.Nonempty → {r | add r ∉ U}.Countable)
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter A B ha hb := by
    refine ⟨ha.1.inter hb.1, ?_⟩
    rintro ⟨z, h, k⟩
    exact ((ha.2 ⟨z, h⟩).union (hb.2 ⟨z, k⟩)).mono fun _ hn ↦ not_and_or.mp hn
  isOpen_sUnion A ha := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ha U hu).1
    · rintro ⟨z, U, hu, hz⟩
      apply ((ha U hu).2 ⟨z, hz⟩).mono
      exact fun _ hn h ↦ hn (mem_sUnion.mpr ⟨_, hu, h⟩)

private def inc : C(X, Upper X) := ⟨old, continuous_def.mpr fun _ h ↦ h.1⟩

private instance : PreirreducibleSpace (Upper X) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨u, _, h⟩ ⟨v, _, k⟩
    have hc := (hu.2 ⟨u, h⟩).union (hv.2 ⟨v, k⟩)
    by_contra he
    exact not_countable_univ (hc.mono fun r _ ↦ not_and_or.mp
      fun hr ↦ he ⟨add r, trivial, hr.1, hr.2⟩)

private instance : ExtremallyDisconnected (Upper X) :=
  extremallyDisconnected_of_preirreducibleSpace

private def basic (U : Set X) (E : Set ℝ) : Set (Upper X) :=
  {z | match z with
    | old x => x ∈ U
    | add r => r ∉ E}

private theorem basic_open {U : Set X} {E : Set ℝ} (hu : IsOpen U) (he : E.Countable) :
    IsOpen (basic U E) :=
  ⟨hu, fun _ ↦ he.mono fun _ h ↦ not_not.mp h⟩

private theorem finite {K : Set (Upper X)} (hk : IsCompact K) :
    (add ⁻¹' K).Finite := by
  classical
  by_contra h
  obtain ⟨S, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite h
  let U (r : ℝ) := basic (Set.univ : Set X) (S \ {r})
  have ho (r) : IsOpen (U r) := basic_open isOpen_univ (hc.mono sdiff_subset)
  have hcov : K ⊆ ⋃ r, U r := by
    rintro (x | r) _
    · exact mem_iUnion.mpr ⟨0, trivial⟩
    · exact mem_iUnion.mpr ⟨r, fun hn ↦ hn.2 rfl⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ ho hcov
  refine hi (F.finite_toSet.subset ?_)
  intro r hr
  obtain ⟨s, hs', h⟩ := mem_iUnion₂.mp (hF (show add r ∈ K from hs hr))
  have e : r = s := by_contra fun hn ↦ h ⟨hr, hn⟩
  exact e.symm ▸ hs'

private theorem returns : Returns (inc : C(X, Upper X)) := by
  intro b K hk
  let r : Upper X → X
    | old x => x
    | add _ => b
  refine ⟨r, continuousOn_iff.mpr ?_, _, .refl _, fun _ ↦ rfl⟩
  intro z _ U hu h
  by_cases hb : b ∈ U
  · refine ⟨_, basic_open hu countable_empty, ?_, ?_⟩
    · cases z with
      | old x => exact h
      | add a => exact id
    · rintro (x | a) hy
      · exact hy.1
      · exact hb
  · refine ⟨_, basic_open hu (finite hk).countable, ?_, ?_⟩
    · cases z with
      | old x => exact h
      | add a => exact (hb h).elim
    · rintro (x | a) hy
      · exact hy.1
      · exact (hy.1 hy.2).elim

end Upper


open CWManifolds CWComplexes.Lefschetz

private theorem eight : Returns (Lower.inc : C(FigureEight, Lower FigureEight)) := by
  have := FigureEight.cwComplexSpace
  have := FigureEight.compactSpace
  exact Lower.returns cw_compact_locallyContractible

private theorem projective : Returns
    (Lower.inc : C(RealProjectiveThreeSpace, Lower RealProjectiveThreeSpace)) := by
  have := realProjectiveThreeSpace_cwComplexSpace
  have := realProjectiveThreeSpace_pathConnectedSpace
  exact Lower.returns cw_compact_locallyContractible

public section

/-- TBE-OP-6955. An ultraconnected space with nonabelian fundamental group. -/
theorem op6955 : Curated100Frontier6955 :=
  ⟨Lower FigureEight, inferInstance, inferInstance,
    nonabelian eight FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-6956. An ultraconnected space with torsion in its fundamental group. -/
theorem op6956 : Curated100Frontier6956 :=
  ⟨Lower RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion projective realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10146. A hyperconnected space with torsion in its fundamental group. -/
theorem op10146 : Curated100Frontier10146 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion Upper.returns realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10148. A strongly connected space with torsion in its fundamental group. -/
theorem op10148 : Curated100Frontier10148 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion Upper.returns realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10150. A hyperconnected space with nonabelian fundamental group. -/
theorem op10150 : Curated100Frontier10150 :=
  ⟨Upper FigureEight, inferInstance, inferInstance,
    nonabelian Upper.returns FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-10152. A strongly connected space with nonabelian fundamental group. -/
theorem op10152 : Curated100Frontier10152 :=
  ⟨Upper FigureEight, inferInstance, inferInstance,
    nonabelian Upper.returns FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-10155. A hyperconnected space with a nontrivial higher homotopy group. -/
theorem op10155 : Curated100Frontier10155 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher Upper.returns realProjectiveThreeSpace_not_aspherical⟩

/-- TBE-OP-10157. A strongly connected space with a nontrivial higher homotopy group. -/
theorem op10157 : Curated100Frontier10157 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher Upper.returns realProjectiveThreeSpace_not_aspherical⟩

/-- TBE-OP-10506. An extremally disconnected space with torsion in its fundamental group. -/
theorem op10506 : Curated100Frontier10506 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion Upper.returns realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10508. An extremally disconnected space with nonabelian fundamental group. -/
theorem op10508 : Curated100Frontier10508 :=
  ⟨Upper FigureEight, inferInstance, inferInstance,
    nonabelian Upper.returns FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-10510. An extremally disconnected space with a nontrivial higher homotopy group. -/
theorem op10510 : Curated100Frontier10510 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher Upper.returns realProjectiveThreeSpace_not_aspherical⟩

/-- TBE-OP-10512. An ultraconnected space with a nontrivial higher homotopy group. -/
theorem op10512 : Curated100Frontier10512 :=
  ⟨Lower RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher projective realProjectiveThreeSpace_not_aspherical⟩

end

end TopologyByExample.OpenProblems.Solutions.FiniteSupports
