/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.Submetrizable

/-!
# A submetrizable space of countable extent projecting onto the first uncountable ordinal

Take disjoint subsets of the real line indexed by countable ordinals, each meeting
every uncountable closed set. Their graph has countable extent. A sequence of ordinal
bounds suffices to detect an accumulation point of any uncountable set. The two
projections give submetrizability and failure of Lindelöfness respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal (mk continuum)

namespace TopologyByExample.OrdinalBernsteinGraph

open BernsteinUncountableClosed (UClosed cardinal_member)
open BernsteinRecursion (Index)

open Cardinal in
/-- The tasks are indexed by the continuum. -/
theorem card_tasks : #(UClosed × OmegaOne) = 𝔠 := by
  apply le_antisymm
  · have h : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega (1 : Ordinal.{0})).ToType = ℵ₁
      rw [mk_toType, Ordinal.card_omega]
    rw [mk_prod, BernsteinUncountableClosed.cardinal_family, h, lift_id, lift_id]
    exact (mul_le_mul' le_rfl aleph_one_le_continuum).trans_eq continuum_mul_self
  rw [← BernsteinUncountableClosed.cardinal_family]
  exact mk_le_of_injective (f := fun C ↦ (C, (⊥ : OmegaOne))) fun _ _ h ↦ congrArg Prod.fst h

/-- An enumeration of the pairs of an uncountable closed set and a countable ordinal. -/
def task : Index ≃ UClosed × OmegaOne :=
  (Cardinal.eq.mp (BernsteinRecursion.cardinal_index.trans card_tasks.symm)).some

/-- Choose a fresh real in each prescribed closed set. -/
def label (i : Index) : ℝ :=
  (BernsteinRecursion.pairs (fun j ↦ (task j).1.val) (fun _ ↦ cardinal_member _) i).1

private theorem label_injective : Function.Injective label :=
  BernsteinRecursion.first_injective (fun j ↦ (task j).1.val) (fun _ ↦ cardinal_member _)

/-- The graph assigns each chosen real its prescribed ordinal. -/
def graph : Set (ℝ × OmegaOne) := range fun i ↦ (label i, (task i).2)

/-- The subspace topology from the product of the line and the countable ordinals. -/
abbrev Space := ↥graph

/-- Each level meets every uncountable closed set of real coordinates. -/
theorem meets (a : OmegaOne) (K : Set ℝ) (hk : IsClosed K) (hu : ¬K.Countable) :
    ∃ r ∈ K, (r, a) ∈ graph := by
  obtain ⟨i, hi⟩ := task.surjective (⟨K, hk, hu⟩, a)
  have hm : label i ∈ (task i).1.val :=
    (BernsteinRecursion.pairs_spec (fun j ↦ (task j).1.val) (fun _ ↦ cardinal_member _) i).1
  exact ⟨label i, by rwa [hi] at hm, i,
    Prod.ext rfl (congrArg (fun t : UClosed × OmegaOne ↦ t.2) hi)⟩

/-- The first projection is injective. -/
theorem injective : Function.Injective (fun x : Space ↦ x.val.1) := by
  rintro ⟨_, ⟨i, rfl⟩⟩ ⟨_, ⟨j, rfl⟩⟩ h
  obtain rfl := label_injective h
  rfl

/-- The second projection is onto. -/
theorem surjective : Function.Surjective (fun x : Space ↦ x.val.2) := by
  intro a
  obtain ⟨r, _, hr⟩ := meets a univ isClosed_univ not_countable_univ
  exact ⟨⟨_, hr⟩, rfl⟩

/-- There is a point at height zero. -/
theorem nonempty : Nonempty Space := by
  obtain ⟨x, _⟩ := surjective ⊥
  exact ⟨x⟩

/-- The projection onto an uncountable space gives distinct points. -/
theorem nontrivial : Nontrivial Space := surjective.nontrivial

/-- The graph is a completely regular subspace. -/
theorem completelyRegular : CompletelyRegularSpace Space := inferInstance

/-- The topology induced by the first projection is metrizable and coarser. -/
theorem submetrizable : SubmetrizableSpace Space := by
  have hc : Continuous (fun x : Space ↦ x.val.1) := continuous_subtypeVal.fst
  refine ⟨_, continuous_iff_le_induced.mp hc, ?_⟩
  let : TopologicalSpace Space := induced (fun x : Space ↦ x.val.1) inferInstance
  exact (IsEmbedding.induced injective).metrizableSpace

/-- There is one point for each task. -/
theorem cardinality : mk Space = continuum := by
  have hi : Function.Injective (fun i ↦ (label i, (task i).2)) :=
    fun _ _ h ↦ label_injective (congrArg (fun t : ℝ × OmegaOne ↦ t.1) h)
  simpa only [Space, graph, Cardinal.lift_id, BernsteinRecursion.cardinal_index] using
    Cardinal.mk_range_eq_of_injective hi

/-- A Lindelöf graph would have Lindelöf ordinal projection. -/
theorem not_lindelof : ¬LindelofSpace Space := by
  intro h
  apply OmegaOne.not_lindelofSpace
  apply isLindelof_univ_iff.mp
  have hc : Continuous (fun x : Space ↦ x.val.2) := continuous_subtypeVal.snd
  have hl := isLindelof_range hc
  rwa [surjective.range_eq] at hl

private abbrev height (x : Space) := x.val.2

private abbrev real (x : Space) := x.val.1

private theorem separating {D : Set Space} (x : Space) (hx : ¬AccPt x (𝓟 D)) :
    ∃ (U : Set ℝ) (V : Set OmegaOne),
      U ∈ countableBasis ℝ ∧ real x ∈ U ∧ IsOpen V ∧ height x ∈ V ∧
        ∀ y ∈ D, real y ∈ U → height y ∈ V → y = x := by
  rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot,
    mem_closure_iff] at hx
  push Not at hx
  obtain ⟨W, hw, hxw, hmiss⟩ := hx
  obtain ⟨R, hr, hrw⟩ := isOpen_induced_iff.mp hw
  rw [← hrw] at hxw hmiss
  obtain ⟨I, V, hi, hv, hxi, hxv, hrect⟩ := isOpen_prod_iff.mp hr (real x) (height x) hxw
  obtain ⟨U, hu, hxu, hui⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hxi hi
  refine ⟨U, V, hu, hxu, hv, hxv, fun y hy hyr hyv ↦ ?_⟩
  by_contra h
  exact Set.not_nonempty_iff_eq_empty.mpr hmiss ⟨y, hrect ⟨hui hyr, hyv⟩, hy, h⟩

private def hits (D : Set Space) (U : Set ℝ) := {x ∈ D | real x ∈ U}

private theorem common_limit (D : Set Space) (hsmall : ∀ a, {x ∈ D | height x ≤ a}.Countable) :
    ∃ δ : OmegaOne, ∀ U ∈ countableBasis ℝ, ¬(hits D U).Countable →
      ∀ V : Set OmegaOne, IsOpen V → δ ∈ V →
        ∃ y ∈ hits D U, height y ∈ V ∧ height y < δ := by
  let L := {U ∈ countableBasis ℝ | ¬(hits D U).Countable}
  have : Countable L := ((countable_countableBasis ℝ).mono
    (show L ⊆ countableBasis ℝ from fun _ h ↦ h.1)).to_subtype
  have step (a : OmegaOne) (U : L) : ∃ y ∈ hits D U.val, a < height y := by
    by_contra! h
    apply U.property.2
    apply (hsmall a).mono
    exact fun y hy ↦ ⟨hy.1, h y hy⟩
  choose y hy hlt using step
  have upper (a : OmegaOne) : ∃ b, a < b ∧ ∀ U, height (y a U) < b := by
    obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable
      ((countable_range (fun U ↦ height (y a U))).insert a)
    obtain ⟨b, hb⟩ := exists_gt c
    exact ⟨b, (hc (mem_insert _ _)).trans_lt hb, fun U ↦
      (hc (mem_insert_of_mem _ (mem_range_self U))).trans_lt hb⟩
  choose next hn hnext using upper
  let a : ℕ → OmegaOne := Nat.rec ⊥ (fun _ b ↦ next b)
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hn (a n)
  have hb := OmegaOne.bddAbove_of_countable (countable_range a)
  let δ := ⨆ n, a n
  have hall (n) : a n < δ := (ha (Nat.lt_succ_self n)).trans_le (le_ciSup hb (n + 1))
  refine ⟨δ, fun U hu h V hv hd ↦ ?_⟩
  obtain ⟨l, hl, hlv⟩ := exists_Ioc_subset_of_mem_nhds (hv.mem_nhds hd) ⟨a 0, hall 0⟩
  obtain ⟨n, hln⟩ := exists_lt_of_lt_ciSup hl
  let u : L := ⟨U, hu, h⟩
  have hd' : height (y (a n) u) < δ := (hnext (a n) u).trans (hall (n + 1))
  exact ⟨y (a n) u, hy _ _, hlv ⟨hln.trans (hlt _ _), hd'.le⟩, hd'⟩

/-- Every uncountable subset has an accumulation point. -/
theorem countable_extent (D : Set Space) (hd : ¬D.Countable) : ∃ x, AccPt x (𝓟 D) := by
  by_contra! h
  choose U V hu hr hv hh hsep using fun x ↦ separating x (h x)
  have bounded (a : OmegaOne) : {x ∈ D | height x ≤ a}.Countable := by
    let f (x : Space) := (U x, height x)
    have hf : MapsTo f {x ∈ D | height x ≤ a} (countableBasis ℝ ×ˢ Iic a) :=
      fun x hx ↦ ⟨hu x, hx.2⟩
    refine hf.countable_of_injOn ?_ ((countable_countableBasis ℝ).prod
      (OmegaOne.countable_Iic a))
    intro x hx y _ he
    obtain ⟨he₁, he₂⟩ := Prod.mk.inj he
    exact hsep y x hx.1 (he₁ ▸ hr x) (he₂.symm ▸ hh y)
  let B := {u ∈ countableBasis ℝ | (hits D u).Countable}
  have hb : B.Countable := (countable_countableBasis ℝ).mono fun _ hu ↦ hu.1
  let K := (⋃ u ∈ B, u)ᶜ
  have hk : IsClosed K :=
    (isOpen_biUnion fun u (hu : u ∈ B) ↦ isOpen_of_mem_countableBasis hu.1).isClosed_compl
  have hunc : ¬K.Countable := by
    intro hc
    apply hd
    refine ((hc.preimage injective).union (hb.biUnion fun _ h ↦ h.2)).mono ?_
    intro x hx
    by_cases h : real x ∈ K
    · exact Or.inl h
    obtain ⟨u, hub, hxu⟩ := mem_iUnion₂.mp (not_not.mp h)
    exact Or.inr (mem_iUnion₂.mpr ⟨u, hub, hx, hxu⟩)
  obtain ⟨δ, hδ⟩ := common_limit D bounded
  obtain ⟨r, hrk, hg⟩ := meets δ K hk hunc
  let x : Space := ⟨(r, δ), hg⟩
  have hlarge : ¬(hits D (U x)).Countable := fun hc ↦
    hrk (mem_iUnion₂.mpr ⟨U x, ⟨hu x, hc⟩, hr x⟩)
  obtain ⟨y, hy, hyv, hyδ⟩ := hδ _ (hu x) hlarge _ (hv x) (hh x)
  exact hyδ.ne (congrArg height (hsep x y hy.1 hy.2 hyv))

end TopologyByExample.OrdinalBernsteinGraph
