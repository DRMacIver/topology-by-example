/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinSet
public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.ClosureCovers
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Cardinals.StandardCompact
import Mathlib.Topology.Separation.GDelta

/-!
# Doubling a Bernstein set in the compactified line

Over a Bernstein set there are two disjoint open copies. Points over its
complement have neighbourhoods containing both copies over a neighbourhood
in the compactified line. The resulting space is H-closed and second
countable. The pairs of opposite points witness failure of a small diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.BernsteinDouble

open BernsteinUncountableClosed RealBernstein

/-- The compact base of the construction. -/
abbrev Base := OnePoint ℝ

/-- Points in the Bernstein set are doubled. -/
def doubled : Set Base := ((↑) : ℝ → Base) '' bern

private theorem uncountable_doubled : ¬ doubled.Countable :=
  fun h ↦ not_countable_bern
    (countable_of_injective_of_countable_image OnePoint.coe_injective.injOn h)

private theorem dense_doubled : Dense doubled :=
  OnePoint.denseRange_coe.dense_image OnePoint.continuous_coe
    (Hits.dense BernsteinSet.hits)

private theorem closed_countable {F : Set Base} (hf : IsClosed F)
    (hs : F ⊆ doubled ∨ F ⊆ doubledᶜ) : F.Countable := by
  let e := ((↑) : ℝ → Base)
  have hc : (e ⁻¹' F).Countable := by
    by_contra hn
    have ho := hf.preimage OnePoint.continuous_coe
    rcases hs with hs | hs
    · obtain ⟨x, hx, h⟩ := BernsteinSet.hits_compl _ ho hn
      obtain ⟨y, hy, he⟩ := hs hx
      exact h (OnePoint.coe_injective he ▸ hy)
    obtain ⟨x, hx, h⟩ := BernsteinSet.hits _ ho hn
    exact hs hx (mem_image_of_mem _ h)
  refine ((hc.image e).insert OnePoint.infty).mono fun x hx ↦ ?_
  cases x with
  | none => exact .inl rfl
  | some x => exact .inr ⟨x, hx, rfl⟩

/-- The two isolated side labels and the common label. -/
inductive Label
  | side (b : Bool)
  | shared
  deriving Fintype

open Label

/-- Only the whole label set is a neighbourhood of the shared label. -/
instance : TopologicalSpace Label where
  IsOpen U := shared ∈ U → ∀ z, z ∈ U
  isOpen_univ _ := mem_univ
  isOpen_inter U V hu hv h z := ⟨hu h.1 z, hv h.2 z⟩
  isOpen_sUnion U hu h z := by
    obtain ⟨V, hv, hm⟩ := mem_sUnion.mp h
    exact mem_sUnion.mpr ⟨V, hv, hu V hv hm z⟩

/-- The double, as a subspace of the product with the three labels. -/
abbrev Space := {p : Base × Label // p.2 = shared ↔ p.1 ∉ doubled}

/-- Forget the label. -/
def proj (x : Space) := x.val.1

/-- The point on side b or the common point if there is no split. -/
def lift (b : Bool) (t : Base) : Space := by
  classical
  exact ⟨(t, if t ∈ doubled then side b else shared), by by_cases ht : t ∈ doubled <;> simp [ht]⟩

/-- The forgetful map is a left inverse to each lift. -/
@[simp] theorem proj_lift (b : Bool) (t : Base) : proj (lift b t) = t := rfl

private theorem side_lift (b : Bool) {t : Base} (ht : t ∈ doubled) :
    (lift b t).val.2 = side b := by simp [lift, ht]

private theorem shared_lift (b : Bool) {t : Base} (ht : t ∉ doubled) :
    (lift b t).val.2 = shared := by simp [lift, ht]

private theorem exists_lift (x : Space) : ∃ b, lift b (proj x) = x := by
  rcases x with ⟨⟨t, s⟩, h⟩
  cases s with
  | side b =>
    have ht : t ∈ doubled := by_contra fun he ↦ by cases h.mpr he
    exact ⟨b, Subtype.ext (Prod.ext rfl (side_lift b ht))⟩
  | shared => exact ⟨false, Subtype.ext (Prod.ext rfl (shared_lift false (h.mp rfl)))⟩

/-- There is a point over infinity. -/
theorem nonempty : Nonempty Space := ⟨lift false OnePoint.infty⟩

private theorem second_base : SecondCountableTopology Base := by
  rw [← Cardinals.weight_eq_aleph0_iff, Cardinals.Standard.weight_onePoint,
    Cardinals.weight_eq_aleph0_iff]
  infer_instance

/-- The finite label space and compactified line both have countable bases. -/
theorem secondCountableTopology : SecondCountableTopology Space := by
  have : SecondCountableTopology Base := second_base
  have : SecondCountableTopology Label := Finite.toSecondCountableTopology
  exact IsEmbedding.subtypeVal.secondCountableTopology

private theorem continuous_proj : Continuous proj :=
  continuous_fst.comp continuous_subtypeVal

private theorem open_side (b : Bool) : IsOpen {x : Space | x.val.2 = side b} := by
  have ho : IsOpen ({side b} : Set Label) := fun h ↦ by cases h
  exact ho.preimage (continuous_snd.comp continuous_subtypeVal)

/-- Different projections or opposite sides separate any two distinct points. -/
theorem t2Space : T2Space Space := by
  constructor
  intro x y hxy
  by_cases he : proj x = proj y
  · have hd : x.val.2 ≠ y.val.2 := fun h ↦ hxy (Subtype.ext (Prod.ext he h))
    have hs : x.val.2 = shared ↔ y.val.2 = shared := by
      rw [x.property, y.property, show x.val.1 = y.val.1 from he]
    obtain ⟨b, hb⟩ : ∃ b, x.val.2 = side b := by
      cases hx : x.val.2 with
      | side b => exact ⟨b, rfl⟩
      | shared => exact (hd (hx.trans (hs.mp hx).symm)).elim
    obtain ⟨c, hc⟩ : ∃ c, y.val.2 = side c := by
      cases hy : y.val.2 with
      | side c => exact ⟨c, rfl⟩
      | shared => exact (hd ((hs.mpr hy).trans hy.symm)).elim
    exact ⟨_, _, open_side b, open_side c, hb, hc,
      disjoint_left.mpr fun _ h k ↦ hd (hb.trans (h.symm.trans (k.trans hc.symm)))⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation he
  exact ⟨_, _, hu.preimage continuous_proj, hv.preimage continuous_proj,
    hx, hy, hd.preimage proj⟩

private theorem neighbourhood {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set Base, IsOpen V ∧ proj x ∈ V ∧ ∀ y : Space,
      proj y ∈ V → (x.val.2 = shared ∨ y.val.2 = x.val.2) → y ∈ U := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨V, T, hv, ht, hxv, hxt, hs⟩ := isOpen_prod_iff.mp hw _ _ hx
  refine ⟨V, hv, hxv, fun y hy he ↦ hs (show y.val ∈ V ×ˢ T from ⟨hy, ?_⟩)⟩
  rcases he with he | he
  · exact ht (he ▸ hxt) y.val.2
  exact he.symm ▸ hxt

private theorem side_neighbourhood (b : Bool) (x : Base) {U : Set Space}
    (ho : IsOpen U) (hx : lift b x ∈ U) :
    ∃ V : Set Base, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∈ doubled → lift b y ∈ U := by
  obtain ⟨V, hv, hxv, hs⟩ := neighbourhood ho hx
  refine ⟨V, hv, hxv, fun y hy hd ↦ hs _ hy ?_⟩
  by_cases hx : x ∈ doubled
  · exact .inr ((side_lift b hd).trans (side_lift b hx).symm)
  exact .inl (shared_lift b hx)

/-- A finite subfamily covers both open sides, whose union is dense. -/
theorem hClosed : HClosedSpace Space := by
  classical
  refine ⟨t2Space, QuasiHClosedSpace.iff_dense.mpr ?_⟩
  intro C ho hc
  have hex (z : Base × Bool) : ∃ U ∈ C, lift z.2 z.1 ∈ U :=
    mem_sUnion.mp (show lift z.2 z.1 ∈ ⋃₀ C by rw [hc]; trivial)
  choose U hu hz using hex
  choose V hv hx hs using fun z ↦ side_neighbourhood z.2 z.1 (ho _ (hu z)) (hz z)
  let W (z : Base × Bool) := V z ×ˢ {z.2}
  have hw (z : Base × Bool) : IsOpen (W z) :=
    (hv z).prod (isOpen_discrete _)
  obtain ⟨s, hcov⟩ := isCompact_univ.elim_finite_subcover W hw
    (fun z _ ↦ mem_iUnion.mpr ⟨z, hx z, rfl⟩)
  refine ⟨s.image U, ?_, dense_iff_inter_open.mpr ?_⟩
  · intro A ha
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp ha
    exact hu z
  rintro O hO ⟨x, hxo⟩
  obtain ⟨b, hb⟩ := exists_lift x
  obtain ⟨T, ht, hxt, he⟩ := side_neighbourhood b (proj x) hO (hb.symm ▸ hxo)
  obtain ⟨y, hy, hd⟩ := dense_doubled.inter_open_nonempty _ ht ⟨_, hxt⟩
  obtain ⟨z, hzs, hyz⟩ := mem_iUnion₂.mp (hcov (mem_univ (y, b)))
  have eq : b = z.2 := hyz.2
  refine ⟨lift b y, he y hy hd, mem_iUnion₂.mpr ⟨U z, Finset.mem_image_of_mem _ hzs, ?_⟩⟩
  rw [eq]
  exact hs z y hyz.1 hd

private theorem finite_fibres {S : Set Space} (hc : (proj '' S).Countable) : S.Countable := by
  refine (hc.biUnion fun t _ ↦ countable_range fun b ↦ lift b t).mono fun x hx ↦ ?_
  exact mem_iUnion₂.mpr ⟨proj x, mem_image_of_mem _ hx, exists_lift x⟩

/-- No uncountable subset of the double can be compact. -/
theorem compactSetsCountable : CompactSetsCountable Space := by
  intro S hk
  have : SecondCountableTopology Base := second_base
  have hp := (hk.image continuous_proj).isClosed
  let F := proj '' S ∩ doubledᶜ
  have hf : IsClosed F := by
    have ho : IsOpen ({shared}ᶜ : Set Label) := fun h ↦ (h rfl).elim
    have hc : IsClosed {x : Space | x.val.2 = shared} :=
      (isOpen_compl_iff.mp ho).preimage (continuous_snd.comp continuous_subtypeVal)
    have he : F = proj '' (S ∩ {x | x.val.2 = shared}) := by
      refine Subset.antisymm ?_ ?_
      · rintro y ⟨⟨x, hx, rfl⟩, hy⟩
        exact ⟨x, ⟨hx, x.property.mpr hy⟩, rfl⟩
      rintro y ⟨x, ⟨hx, hy⟩, rfl⟩
      exact ⟨mem_image_of_mem _ hx, x.property.mp hy⟩
    rw [he]
    exact ((hk.inter_right hc).image continuous_proj).isClosed
  have hc := closed_countable hf (.inr inter_subset_right)
  obtain ⟨U, hu, he⟩ := hf.isGδ.eq_iInter_nat
  have hs (n) : (proj '' S ∩ (U n)ᶜ).Countable := by
    refine closed_countable (hp.inter (hu n).isClosed_compl) (.inl ?_)
    intro x hx
    by_contra hn
    have hm : x ∈ F := ⟨hx.1, hn⟩
    exact hx.2 (mem_iInter.mp (he ▸ hm) n)
  apply finite_fibres
  refine (hc.union (countable_iUnion hs)).mono fun x hx ↦ ?_
  by_cases hm : x ∈ F
  · exact .inl hm
  obtain ⟨n, hn⟩ := not_forall.mp (show ¬ ∀ n, x ∈ U n from
    fun h ↦ hm (he.symm ▸ mem_iInter.mpr h))
  exact .inr (mem_iUnion.mpr ⟨n, hx, hn⟩)

private theorem split {x : Base} (h : x ∈ doubled) : lift false x ≠ lift true x := by
  intro e
  have he := congrArg (fun z : Space ↦ z.val.2) e
  change (lift false x).val.2 = (lift true x).val.2 at he
  rw [side_lift false h, side_lift true h] at he
  cases he

/-- There are two distinct points over each member of the Bernstein set. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨x, hx⟩ := nonempty_of_not_subset (s := doubled) (t := ∅)
    fun h ↦ uncountable_doubled (countable_empty.mono h)
  exact ⟨_, _, split hx.1⟩

/-- Every uncountable collection of pairs of opposite points accumulates on the diagonal. -/
theorem not_smallDiagonal : ¬ SmallDiagonal Space := by
  intro h
  let p (x : Base) := (lift false x, lift true x)
  let q (z : Space × Space) := proj z.1
  have hi : Injective p := fun _ _ e ↦ congrArg q e
  have hu : ¬ (p '' doubled).Countable := fun hcnt ↦
    uncountable_doubled (countable_of_injective_of_countable_image hi.injOn hcnt)
  have hs : p '' doubled ⊆ (diagonal Space)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩
    exact split hx
  obtain ⟨T, ht, hn, hc⟩ := SmallDiagonal.iff_on.mp h _ hs hu
  have hu' : ¬ (q '' T).Countable := by
    intro hh
    refine hn ((hh.image p).mono fun y hy ↦ ?_)
    obtain ⟨t, _, rfl⟩ := ht hy
    exact ⟨t, mem_image_of_mem q hy, rfl⟩
  have he : ¬ closure (q '' T) ⊆ doubled :=
    fun hsub ↦ hu' ((closed_countable isClosed_closure (.inl hsub)).mono subset_closure)
  obtain ⟨x, hx, hd⟩ := not_subset.mp he
  let z := lift false x
  refine hc (show (z, z) ∈ closure T from ?_) rfl
  refine mem_closure_iff.mpr fun W hw hz ↦ ?_
  obtain ⟨A, B, ha, hb, hza, hzb, hs⟩ := isOpen_prod_iff.mp hw z z hz
  obtain ⟨U, hu, hzu, hu'⟩ := neighbourhood ha hza
  obtain ⟨V, hv, hzv, hv'⟩ := neighbourhood hb hzb
  obtain ⟨_, hy, t, ht', rfl⟩ := mem_closure_iff.mp hx _ (hu.inter hv) ⟨hzu, hzv⟩
  obtain ⟨y, _, rfl⟩ := ht ht'
  exact ⟨p y, hs ⟨hu' _ hy.1 (.inl (shared_lift false hd)),
    hv' _ hy.2 (.inl (shared_lift false hd))⟩, ht'⟩

end TopologyByExample.BernsteinDouble
