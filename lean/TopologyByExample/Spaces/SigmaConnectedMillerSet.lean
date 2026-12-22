/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.MillerCHRecursion
public import TopologyByExample.Theorems.MillerSigmaKey

/-!
# A σ-connected Lipham space under CH

Miller's CH recursion for a biconnected subset of the planar Miller continuum, with one
additional requirement per sequence of closed subsets of the continuum. At stage `a` the
recursion also enumerates the sequences of closed subsets of `MillerPlane.carrier`, and, if some
point that is still free (outside the seed, the earlier curves and the composants of the earlier
points) lies in zero or at least two members of the `a`-th sequence, adds one such point to the
set. If there is no such point, the key lemma `MillerSigma.exists_subset_of_partition` shows that
the `a`-th sequence cannot induce a nontrivial countable closed partition of the final set.

The resulting subspace `SigmaConnectedMillerSet.Space` of the plane is, under CH, a nondegenerate
metrizable biconnected space without a dispersion point (a Lipham space) in which every countable
partition into closed sets is trivial.

## Main declarations

* `SigmaConnectedMillerSet.Space`: the set, defined using CH.
* `SigmaConnectedMillerSet.t1Space`, `nontrivial`, `biconnectedSpace`, `not_hasDispersionPoint`,
  `sigmaConnected`, `widelyConnectedSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.SigmaConnectedMillerSet

open MillerPlane MillerCH

/-! ### Enumerating sequences of closed sets -/

/-- Sequences of closed subsets of the planar Miller continuum. -/
def ClosedSeq : Type :=
  {G : ℕ → Set carrier // ∀ n, IsClosed (G n)}

theorem nonempty_closedSeq : Nonempty ClosedSeq :=
  ⟨⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty⟩⟩

/-- There are at most continuum many sequences of closed subsets of the continuum. -/
theorem cardinal_closedSeq : #ClosedSeq ≤ 𝔠 := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis carrier
  have : Countable B := hBc.to_subtype
  let code : ClosedSeq → Set (ℕ × B) := fun G ↦ {q | (q.2 : Set carrier) ⊆ (G.val q.1)ᶜ}
  have hi : Function.Injective code := by
    intro F G he
    apply Subtype.ext
    funext n
    apply compl_injective
    apply hB.eq_of_forall_subset_iff (F.property n).isOpen_compl (G.property n).isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he (n, ⟨U, hU⟩)
  calc
    #ClosedSeq ≤ #(Set (ℕ × B)) := Cardinal.mk_le_of_injective hi
    _ = 2 ^ #(ℕ × B) := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- Under CH, the sequences of closed sets admit an `OmegaOne`-indexed enumeration. -/
theorem exists_closedSeq_enumeration (hCH : continuum.{0} = aleph 1) :
    ∃ e : OmegaOne → ClosedSeq, Function.Surjective e := by
  have := nonempty_closedSeq
  have hc : #ClosedSeq ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_closedSeq
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- The three enumerations driving the recursion. -/
structure Enum where
  /-- The enumeration of the good separators. -/
  sep : OmegaOne → GoodSeparator
  /-- The enumeration of the good traces. -/
  trace : OmegaOne → GoodTrace
  /-- The enumeration of the sequences of closed sets. -/
  seq : OmegaOne → ClosedSeq
  sep_surjective : Function.Surjective sep
  trace_surjective : Function.Surjective trace
  seq_surjective : Function.Surjective seq

/-- Under CH, the three enumerations exist. -/
theorem nonempty_enum (hCH : continuum.{0} = aleph 1) : Nonempty Enum := by
  obtain ⟨s, hs⟩ := exists_separator_enumeration hCH
  obtain ⟨t, ht⟩ := exists_trace_enumeration hCH
  obtain ⟨q, hq⟩ := exists_closedSeq_enumeration hCH
  exact ⟨⟨s, t, q, hs, ht, hq⟩⟩

/-! ### The stages -/

theorem subsingleton_extra (e : Option carrier) : {x : carrier | e = some x}.Subsingleton :=
  fun _ hx _ hy ↦ Option.some.inj (hx.symm.trans hy)

/-- Output of one stage: a fresh point, possibly an extra point, and a curve. -/
structure Stage where
  /-- The fresh point chosen in the stage's separator. -/
  point : carrier
  /-- The optional extra point repairing the stage's sequence of closed sets. -/
  extra : Option carrier
  /-- The local curve chosen for the stage's trace subset. -/
  curve : LocalCurve seedPlane
  /-- The fresh point lies outside the seed. -/
  point_notMem_seed : point ∉ seed
  /-- The extra point lies outside the seed. -/
  extra_notMem_seed : ∀ z, extra = some z → z ∉ seed
  /-- The extra point lies outside the composant of the fresh point. -/
  extra_notMem_composant : ∀ z, extra = some z → z ∉ composant point

/-- The points added at one stage. -/
def Stage.pts (S : Stage) : Set carrier :=
  insert S.point {x | S.extra = some x}

theorem Stage.mem_pts {S : Stage} {x : carrier} :
    x ∈ S.pts ↔ x = S.point ∨ S.extra = some x := Iff.rfl

theorem Stage.point_mem_pts (S : Stage) : S.point ∈ S.pts := Or.inl rfl

theorem Stage.pts_countable (S : Stage) : S.pts.Countable :=
  (subsingleton_extra S.extra).countable.insert _

theorem Stage.notMem_seed_of_mem_pts (S : Stage) {x : carrier} (hx : x ∈ S.pts) : x ∉ seed := by
  rcases hx with rfl | hx
  · exact S.point_notMem_seed
  · exact S.extra_notMem_seed x hx

/-- The points of one stage lie in pairwise distinct composants. -/
theorem Stage.eq_of_mem_composant (S : Stage) {x y : carrier} (hx : x ∈ S.pts) (hy : y ∈ S.pts)
    (h : y ∈ composant x) : x = y := by
  rcases hx with rfl | hx <;> rcases hy with rfl | hy
  · rfl
  · exact (S.extra_notMem_composant y hy h).elim
  · exact (S.extra_notMem_composant x hx (mem_composant_symm h)).elim
  · exact Option.some.inj (hx.symm.trans hy)

/-- One transfinite stage selects a fresh point in the stage's separator, perhaps one extra point
spoiling the stage's sequence of closed sets, and a curve avoiding all earlier points. -/
theorem exists_stage_step (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) (enumSeq : OmegaOne → ClosedSeq) (a : OmegaOne)
    (old : ∀ b, b < a → Stage) :
    ∃ out : Stage,
      out.point.val ∈ (enumSep a).val ∧
      (∀ b (hb : b < a), ∀ x ∈ out.pts, x.val ∉ (old b hb).curve.curve) ∧
      (∀ b (hb : b < a), ∀ x ∈ out.pts, ∀ r ∈ (old b hb).pts, x ∉ composant r) ∧
      (∀ z, out.extra = some z → ¬∃! n, z ∈ (enumSeq a).val n) ∧
      (out.extra = none → ∀ z : carrier, z ∉ seed →
        (∀ b (hb : b < a), z.val ∉ (old b hb).curve.curve) →
        (∀ b (hb : b < a), ∀ r ∈ (old b hb).pts, z ∉ composant r) →
        z ∉ composant out.point → ∃! n, z ∈ (enumSeq a).val n) ∧
      Disjoint out.curve.curve
        ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
          (Subtype.val : carrier → ℝ × ℝ) '' out.pts ∪
          ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (old b.val b.property).pts) := by
  classical
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let B := enumSep a
  let δ := enumTrace a
  let history : Iio a → LocalCurve seedPlane := fun b ↦ (old b.val b.property).curve
  let D : Set carrier := ⋃ b : Iio a, (old b.val b.property).pts
  have hD : D.Countable := countable_iUnion fun b ↦ (old b.val b.property).pts_countable
  obtain ⟨p, hpB, hpJ, hpD⟩ :=
    exists_fresh_point_of_localCurves B.property.1 B.property.2.1 B.property.2.2.1 B.property.2.2.2
      history hD
  have hp_notMem_seed : p ∉ seed := fun hpS ↦
    B.property.2.2.2.notMem_of_mem_left hpB (mem_image_of_mem _ hpS)
  -- the optional extra point
  let cand : carrier → Prop := fun z ↦ z ∉ seed ∧ (∀ b : Iio a, z.val ∉ (history b).curve) ∧
    (∀ r ∈ D, z ∉ composant r) ∧ z ∉ composant p
  let bad : carrier → Prop := fun z ↦ cand z ∧ ¬∃! n, z ∈ (enumSeq a).val n
  obtain ⟨extra, hextra1, hextra2⟩ : ∃ extra : Option carrier,
      (∀ z, extra = some z → bad z) ∧ (extra = none → ∀ z, ¬bad z) := by
    by_cases h : ∃ z, bad z
    · obtain ⟨z, hz⟩ := h
      exact ⟨some z, fun w hw ↦ (Option.some.inj hw) ▸ hz, fun h ↦ by cases h⟩
    · exact ⟨none, (fun w hw ↦ by cases hw), fun _ ↦ not_exists.mp h⟩
  let curPts : Set carrier := insert p {x | extra = some x}
  have hδc : δ.val.Countable := seed_countable.mono δ.property.1
  have hδΔ : (Subtype.val : carrier → ℝ × ℝ) '' δ.val ⊆ seedPlane := image_mono δ.property.1
  have hcur_cnt : curPts.Countable :=
    (subsingleton_extra extra).countable.insert _
  have hcur_seed : ∀ x ∈ curPts, x ∉ seed := by
    rintro x (rfl | hx)
    · exact hp_notMem_seed
    · exact (hextra1 x hx).1.1
  let H : Set (ℝ × ℝ) :=
    (Subtype.val : carrier → ℝ × ℝ) '' (seed \ δ.val) ∪
      (Subtype.val : carrier → ℝ × ℝ) '' curPts ∪
      ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (old b.val b.property).pts
  have hH : H.Countable :=
    (((seed_countable.mono sdiff_subset).image _).union (hcur_cnt.image _)).union
      (countable_iUnion fun b ↦ (old b.val b.property).pts_countable.image _)
  have hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ.val) H := by
    rw [disjoint_left]
    rintro _ ⟨r, hrδ, rfl⟩ hmem
    rcases hmem with (⟨s, ⟨_, hsnot⟩, hseq⟩ | ⟨x, hxcur, hxeq⟩) | hprev
    · exact hsnot (Subtype.val_injective hseq ▸ hrδ)
    · exact hcur_seed x hxcur (Subtype.val_injective hxeq ▸ δ.property.1 hrδ)
    · obtain ⟨_, ⟨b, rfl⟩, x, hxb, hxeq⟩ := hprev
      exact (old b.val b.property).notMem_seed_of_mem_pts hxb
        (Subtype.val_injective hxeq ▸ δ.property.1 hrδ)
  obtain ⟨x, l, r, c, d, hl, hr, hc, hcd, hd, hδdense⟩ := δ.property.2
  obtain ⟨J, hJH, _⟩ := exists_localCurve hδc hH hδH x hl hr hc hcd hd hδdense
  let out : Stage := ⟨p, extra, J.mono hδΔ, hp_notMem_seed,
    fun z hz ↦ (hextra1 z hz).1.1, fun z hz ↦ (hextra1 z hz).1.2.2.2⟩
  refine ⟨out, hpB, ?_, ?_, ?_, ?_, ?_⟩
  · intro b hb x hx
    rcases hx with rfl | hx
    · exact hpJ ⟨b, hb⟩
    · exact (hextra1 x hx).1.2.1 ⟨b, hb⟩
  · intro b hb x hx r hr
    have hrD : r ∈ D := mem_iUnion.mpr ⟨⟨b, hb⟩, hr⟩
    rcases hx with rfl | hx
    · exact hpD r hrD
    · exact (hextra1 x hx).1.2.2.1 r hrD
  · intro z hz
    exact (hextra1 z hz).2
  · intro hnone z hzs hzJ hzD hzp
    by_contra hne
    exact hextra2 hnone z ⟨⟨hzs, fun b ↦ hzJ b.val b.property,
      fun r hr ↦ by
        obtain ⟨_, ⟨b, rfl⟩, hrb⟩ := hr
        exact hzD b.val b.property r hrb, hzp⟩, hne⟩
  · simpa only [out, LocalCurve.curve_mono, Stage.pts, curPts, H] using hJH

/-- The transfinite sequence of stages. -/
def stages (E : Enum) : OmegaOne → Stage :=
  wellFounded_lt.fix fun a old ↦ (exists_stage_step E.sep E.trace E.seq a old).choose

/-- Specification of the transfinite sequence at every countable ordinal stage. -/
theorem stages_spec (E : Enum) (a : OmegaOne) :
    (stages E a).point.val ∈ (E.sep a).val ∧
      (∀ b < a, ∀ x ∈ (stages E a).pts, x.val ∉ (stages E b).curve.curve) ∧
      (∀ b < a, ∀ x ∈ (stages E a).pts, ∀ r ∈ (stages E b).pts, x ∉ composant r) ∧
      (∀ z, (stages E a).extra = some z → ¬∃! n, z ∈ (E.seq a).val n) ∧
      ((stages E a).extra = none → ∀ z : carrier, z ∉ seed →
        (∀ b < a, z.val ∉ (stages E b).curve.curve) →
        (∀ b < a, ∀ r ∈ (stages E b).pts, z ∉ composant r) →
        z ∉ composant (stages E a).point → ∃! n, z ∈ (E.seq a).val n) ∧
      Disjoint (stages E a).curve.curve
        ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (E.trace a).val) ∪
          (Subtype.val : carrier → ℝ × ℝ) '' (stages E a).pts ∪
          ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (stages E b.val).pts) := by
  rw [stages, WellFounded.fix_eq]
  exact (exists_stage_step E.sep E.trace E.seq a (fun b _ ↦ stages E b)).choose_spec

theorem stages_notMem_curve (E : Enum) {a b : OmegaOne} (hab : a < b) {x : carrier}
    (hx : x ∈ (stages E b).pts) : x.val ∉ (stages E a).curve.curve :=
  (stages_spec E b).2.1 a hab x hx

theorem stages_notMem_composant (E : Enum) {a b : OmegaOne} (hab : a < b) {x r : carrier}
    (hx : x ∈ (stages E b).pts) (hr : r ∈ (stages E a).pts) : x ∉ composant r :=
  (stages_spec E b).2.2.1 a hab x hx r hr

/-- The set built from the enumerations: the seed together with all stage points. -/
def millerSet (E : Enum) : Set carrier :=
  seed ∪ ⋃ a, (stages E a).pts

theorem seed_subset_millerSet (E : Enum) : seed ⊆ millerSet E := subset_union_left

theorem pts_subset_millerSet (E : Enum) (a : OmegaOne) : (stages E a).pts ⊆ millerSet E :=
  fun _ hx ↦ Or.inr (mem_iUnion.mpr ⟨a, hx⟩)

theorem dense_millerSet (E : Enum) : Dense (millerSet E) :=
  seed_dense.mono (seed_subset_millerSet E)

/-- The fresh points of different stages are distinct. -/
theorem point_injective (E : Enum) : Function.Injective fun a ↦ (stages E a).point := by
  intro a b he
  dsimp only at he
  rcases lt_trichotomy a b with h | h | h
  · exact (stages_notMem_composant E h (stages E b).point_mem_pts
      (stages E a).point_mem_pts (he ▸ mem_composant_self _)).elim
  · exact h
  · exact (stages_notMem_composant E h (stages E a).point_mem_pts
      (stages E b).point_mem_pts (he.symm ▸ mem_composant_self _)).elim

/-- The constructed set is nontrivial (in fact uncountable). -/
theorem nontrivial_millerSet (E : Enum) : Nontrivial (millerSet E) := by
  have hunc : ¬Countable (millerSet E) := by
    intro hcnt
    let f : OmegaOne → millerSet E :=
      fun a ↦ ⟨(stages E a).point, pts_subset_millerSet E a (stages E a).point_mem_pts⟩
    have hf : Function.Injective f := fun a b h ↦ point_injective E (congrArg Subtype.val h)
    have hO : Countable OmegaOne := Function.Injective.countable hf
    have hlt : aleph0 < #OmegaOne := by
      rw [OrdinalCardinalities.omegaOne]
      exact aleph0_lt_aleph_one
    exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hO)
  by_contra h
  have : Subsingleton (millerSet E) := not_nontrivial_iff_subsingleton.mp h
  exact hunc inferInstance

/-- The constructed set meets every composant of the planar continuum in a countable set. -/
theorem countable_composant_inter_millerSet (E : Enum) (q : carrier) :
    (millerSet E ∩ composant q).Countable := by
  rw [millerSet, union_inter_distrib_right]
  refine (seed_countable.mono inter_subset_left).union ?_
  apply Set.Subsingleton.countable
  rintro x ⟨hx, hxq⟩ y ⟨hy, hyq⟩
  obtain ⟨a, hxa⟩ := mem_iUnion.mp hx
  obtain ⟨b, hyb⟩ := mem_iUnion.mp hy
  have hxy : x ∈ composant y :=
    indecomposable_carrier.mem_composant_trans (mem_composant_symm hyq) hxq
  rcases lt_trichotomy a b with h | rfl | h
  · exact (stages_notMem_composant E h hyb hxa (mem_composant_symm hxy)).elim
  · exact (stages E a).eq_of_mem_composant hxa hyb (mem_composant_symm hxy)
  · exact (stages_notMem_composant E h hxa hyb hxy).elim

/-- Surjectivity of the separator enumeration makes the constructed set connected. -/
theorem isPreconnected_millerSet (E : Enum) : IsPreconnected (millerSet E) := by
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B seedPlane
  · obtain ⟨a, ha⟩ := E.sep_surjective ⟨B, hBc, hBp, hBs, hdis⟩
    have hpB : (stages E a).point.val ∈ B := by
      have h := (stages_spec E a).1
      rwa [ha] at h
    exact ⟨(stages E a).point, pts_subset_millerSet E a (stages E a).point_mem_pts, hpB⟩
  · rw [not_disjoint_iff] at hdis
    obtain ⟨_, hpB, p, hpS, rfl⟩ := hdis
    exact ⟨p, seed_subset_millerSet E hpS, hpB⟩

/-- Every point of the constructed set lying on the `a`-th curve belongs to the `a`-th trace. -/
theorem mem_trace_of_mem_curve (E : Enum) (a : OmegaOne) {p : carrier}
    (hpM : p ∈ millerSet E) (hpJ : p.val ∈ (stages E a).curve.curve) :
    p ∈ (E.trace a).val := by
  have hdis := (stages_spec E a).2.2.2.2.2
  rcases hpM with hpS | ⟨_, ⟨b, rfl⟩, hpb⟩
  · by_contra hpnot
    exact hdis.notMem_of_mem_left hpJ (Or.inl (Or.inl (mem_image_of_mem _ ⟨hpS, hpnot⟩)))
  · rcases lt_trichotomy b a with hlt | rfl | hgt
    · exact (hdis.notMem_of_mem_left hpJ
        (Or.inr (mem_iUnion.mpr ⟨⟨b, hlt⟩, mem_image_of_mem _ hpb⟩))).elim
    · exact (hdis.notMem_of_mem_left hpJ (Or.inl (Or.inr (mem_image_of_mem _ hpb)))).elim
    · exact (stages_notMem_curve E hgt hpb hpJ).elim

/-- The constructed set is biconnected and has no dispersion point. -/
theorem biconnected_and_not_hasDispersionPoint (E : Enum) :
    BiconnectedSpace (millerSet E) ∧ ¬HasDispersionPoint (millerSet E) := by
  have : WidelyConnectedSpace (millerSet E) :=
    widelyConnectedSpace_of_countable_composant_intersections (isPreconnected_millerSet E)
      (countable_composant_inter_millerSet E)
  have : Nontrivial (millerSet E) := nontrivial_millerSet E
  let sepFamily : Set (Set (millerSet E)) :=
    range fun a : OmegaOne ↦
      (Subtype.val : millerSet E → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stages E a).curve.curve)
  have hsep : ∀ S ∈ sepFamily, MillerTheory.SeparatingSet S := by
    rintro _ ⟨a, rfl⟩
    exact (stages E a).curve.separating_carrier.preimage_subtype (dense_millerSet E)
  have hnotB : ¬MillerTheory.HasPropertyB sepFamily := by
    rintro ⟨Q, hQ⟩
    let D₁ : Set carrier :=
      {p : carrier | ∃ hp : p ∈ seed, (⟨p, seed_subset_millerSet E hp⟩ : millerSet E) ∈ Q}
    have hD₁ : D₁ ⊆ seed := fun _ ⟨hp, _⟩ ↦ hp
    rcases exists_locallyDense_of_seed_partition D₁ hD₁ with hloc₁ | hloc₂
    · obtain ⟨a, ha⟩ := E.trace_surjective ⟨D₁, hD₁, hloc₁⟩
      obtain ⟨z, hzS, hzQ⟩ := (hQ _ ⟨a, rfl⟩).2
      have hzD₁ : z.val ∈ D₁ := by
        have h := mem_trace_of_mem_curve E a z.property hzS
        rwa [ha] at h
      obtain ⟨hpS, hpQ⟩ := hzD₁
      exact hzQ hpQ
    · obtain ⟨a, ha⟩ := E.trace_surjective ⟨seed \ D₁, sdiff_subset, hloc₂⟩
      obtain ⟨z, hzS, hzQ⟩ := (hQ _ ⟨a, rfl⟩).1
      have hzD₂ : z.val ∈ seed \ D₁ := by
        have h := mem_trace_of_mem_curve E a z.property hzS
        rwa [ha] at h
      exact hzD₂.2 ⟨hzD₂.1, by simpa using hzQ⟩
  exact MillerTheory.biconnected_no_dispersion sepFamily hsep hnotB

/-- Every countable partition of the constructed set into closed sets is trivial. -/
theorem sigmaConnected_millerSet (E : Enum) : RadialMore.SigmaConnected (millerSet E) := by
  refine ⟨fun f hf x y ↦ ?_⟩
  let F : ℕ → Set carrier := fun n ↦ (Subtype.val : millerSet E → carrier) '' {x | f x = n}
  let G : ℕ → Set carrier := fun n ↦ closure (F n)
  have hGc : ∀ n, IsClosed (G n) := fun n ↦ isClosed_closure
  have hGiff : ∀ (x : millerSet E) n, (x : carrier) ∈ G n ↔ f x = n := by
    intro x n
    constructor
    · intro hx
      have : x ∈ closure {x : millerSet E | f x = n} := by
        rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
        exact hx
      rwa [(hf n).closure_eq] at this
    · intro hx
      exact subset_closure ⟨x, hx, rfl⟩
  have hex : ∀ z : millerSet E, ∃! n, (z : carrier) ∈ G n := fun z ↦
    ⟨f z, (hGiff z _).2 rfl, fun n hn ↦ ((hGiff z n).1 hn).symm⟩
  obtain ⟨a, ha⟩ := E.seq_surjective ⟨G, hGc⟩
  have haG : (E.seq a).val = G := congrArg Subtype.val ha
  -- the extra point of stage `a` cannot exist
  have hnone : (stages E a).extra = none := by
    cases h : (stages E a).extra with
    | none => rfl
    | some z =>
      exfalso
      have h1 := (stages_spec E a).2.2.2.1 z h
      rw [haG] at h1
      exact h1 (hex ⟨z, pts_subset_millerSet E a (Or.inr h)⟩)
  let D' : Set carrier := (stages E a).pts ∪ ⋃ b : Iio a, (stages E b.val).pts
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  have hD' : D'.Countable :=
    (stages E a).pts_countable.union (countable_iUnion fun b ↦ (stages E b.val).pts_countable)
  have hD'M : D' ⊆ millerSet E := by
    rintro z (hz | hz)
    · exact pts_subset_millerSet E a hz
    · obtain ⟨_, ⟨b, rfl⟩, hzb⟩ := hz
      exact pts_subset_millerSet E b.val hzb
  let Y : Set carrier :=
    seed ∪ D' ∪ {z | (∀ b : Iio a, z.val ∉ (stages E b.val).curve.curve) ∧
      ∀ r ∈ D', z ∉ composant r}
  let J : Iio a → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' seed) :=
    fun b ↦ (stages E b.val).curve
  have hcover : ∀ x, x ∉ Y → (∃ i, x.val ∈ (J i).curve) ∨ ∃ q ∈ D', x ∈ composant q := by
    intro x hx
    by_contra hcon
    push Not at hcon
    exact hx (Or.inr hcon)
  have hpart : ∀ y ∈ Y, ∃! n, y ∈ G n := by
    rintro y ((hy | hy) | hy)
    · exact hex ⟨y, seed_subset_millerSet E hy⟩
    · exact hex ⟨y, hD'M hy⟩
    · by_cases hyS : y ∈ seed
      · exact hex ⟨y, seed_subset_millerSet E hyS⟩
      · have h := (stages_spec E a).2.2.2.2.1 hnone y hyS (fun b hb ↦ hy.1 ⟨b, hb⟩)
          (fun b hb r hr ↦ hy.2 r (Or.inr (mem_iUnion.mpr ⟨⟨b, hb⟩, hr⟩)))
          (hy.2 _ (Or.inl (stages E a).point_mem_pts))
        rwa [haG] at h
  have hMY : ∀ x ∈ millerSet E, x ∈ Y := by
    rintro x (hx | ⟨_, ⟨b, rfl⟩, hxb⟩)
    · exact Or.inl (Or.inl hx)
    · rcases lt_trichotomy b a with hlt | rfl | hgt
      · exact Or.inl (Or.inr (Or.inr (mem_iUnion.mpr ⟨⟨b, hlt⟩, hxb⟩)))
      · exact Or.inl (Or.inr (Or.inl hxb))
      · refine Or.inr ⟨fun c ↦ stages_notMem_curve E (c.property.trans hgt) hxb, ?_⟩
        rintro r (hr | hr)
        · exact stages_notMem_composant E hgt hxb hr
        · obtain ⟨_, ⟨c, rfl⟩, hrc⟩ := hr
          exact stages_notMem_composant E (c.property.trans hgt) hxb hrc
  obtain ⟨m, hm⟩ := MillerSigma.exists_subset_of_partition (Δ₀ := seed) (Y := Y) (D := D')
    (G := G) (J := J)
    (fun _ hx ↦ Or.inl (Or.inl hx)) hD' hcover hGc hpart
  have hall : ∀ z : millerSet E, f z = m := fun z ↦ (hGiff z m).1 (hm (hMY z z.property))
  rw [hall x, hall y]

/-- The seed is a countable dispersion set of the constructed set. -/
theorem hasCountableDispersionSet_millerSet (E : Enum) :
    HasCountableDispersionSet (millerSet E) := by
  have : WidelyConnectedSpace (millerSet E) :=
    widelyConnectedSpace_of_countable_composant_intersections (isPreconnected_millerSet E)
      (countable_composant_inter_millerSet E)
  have hsep : MillerTheory.SeparatingSet
      ((Subtype.val : millerSet E → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stages E ⊥).curve.curve)) :=
    (stages E ⊥).curve.separating_carrier.preimage_subtype (dense_millerSet E)
  refine ⟨(Subtype.val : millerSet E → carrier) ⁻¹' seed,
    seed_countable.preimage Subtype.val_injective, fun C hCsub hCconn ↦ ?_⟩
  by_contra hnot
  have hCdense : Dense C := WidelyConnectedSpace.dense_of_preconnected C hCconn hnot
  obtain ⟨x, hxS, hxC⟩ := hsep.inter_nonempty hCconn hCdense
  exact hCsub hxC ((E.trace ⊥).property.1 (mem_trace_of_mem_curve E ⊥ x.property hxS))

/-- The σ-connected Miller subset of `MillerPlane.carrier` built from CH. -/
def sigmaMillerSet (hCH : continuum.{0} = aleph 1) : Set carrier :=
  millerSet (nonempty_enum hCH).some

/-- The σ-connected Miller subset of `MillerPlane.carrier`, defaulting to `∅` when CH fails. -/
def sigmaSet : Set carrier := by
  classical
  exact if h : continuum.{0} = aleph 1 then sigmaMillerSet h else ∅

/-- Under CH, a separable, metrizable, σ-connected Lipham space (T1, nondegenerate, biconnected,
without a dispersion point). -/
abbrev Space := sigmaSet

theorem set_eq (hCH : continuum.{0} = aleph 1) : sigmaSet = millerSet (nonempty_enum hCH).some := by
  unfold sigmaSet
  exact dite_eq_left hCH

theorem dense (hCH : continuum.{0} = aleph 1) : Dense sigmaSet := by
  rw [set_eq hCH]
  exact dense_millerSet _

theorem countable_composant_inter (hCH : continuum.{0} = aleph 1) (q : carrier) :
    (sigmaSet ∩ composant q).Countable := by
  rw [set_eq hCH]
  exact countable_composant_inter_millerSet _ q

theorem isPreconnected (hCH : continuum.{0} = aleph 1) : IsPreconnected sigmaSet := by
  rw [set_eq hCH]
  exact isPreconnected_millerSet _

theorem widelyConnectedSpace (hCH : continuum.{0} = aleph 1) : WidelyConnectedSpace Space :=
  widelyConnectedSpace_of_countable_composant_intersections
    (isPreconnected hCH) (countable_composant_inter hCH)

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial Space := by
  unfold Space
  rw [set_eq hCH]
  exact nontrivial_millerSet _

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty Space := by
  have := nontrivial hCH
  infer_instance

theorem t1Space : T1Space Space := inferInstance

theorem metrizableSpace : MetrizableSpace Space := inferInstance

theorem secondCountableTopology : SecondCountableTopology Space := inferInstance

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) : BiconnectedSpace Space := by
  unfold Space
  rw [set_eq hCH]
  exact (biconnected_and_not_hasDispersionPoint _).1

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) : ¬HasDispersionPoint Space := by
  unfold Space
  rw [set_eq hCH]
  exact (biconnected_and_not_hasDispersionPoint _).2

theorem sigmaConnected (hCH : continuum.{0} = aleph 1) : RadialMore.SigmaConnected Space := by
  unfold Space
  rw [set_eq hCH]
  exact sigmaConnected_millerSet _

theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet Space := by
  unfold Space
  rw [set_eq hCH]
  exact hasCountableDispersionSet_millerSet _

theorem not_isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace Space :=
  not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
    (dense hCH) (countable_composant_inter hCH)

end TopologyByExample.SigmaConnectedMillerSet
