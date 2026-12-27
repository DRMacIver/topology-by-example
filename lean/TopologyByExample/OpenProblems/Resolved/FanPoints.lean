/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.SouslinFans
import TopologyByExample.Theorems.CompleteProperties

/-!
# The `Gδ`-points of a scattered compact space

Tkachuk asks whether the set of all `Gδ`-points of a scattered compact Hausdorff `ω`-monolithic
space of countable tightness is Čech-complete. We show that it is consistent that the answer is
negative: if there is a Souslin tree, the space of `SouslinFans` is a counterexample.

The closure of a countable set is countable. The space has countable tightness: at the point at
infinity this holds since every uncountable set of nodes contains an infinite antichain. The
`Gδ`-points are the isolated points and the nodes which are not on successor levels. They form a
dense set, and if it is Čech-complete, it is a `Gδ`-set, and the nodes on successor levels form a
countable union of closed sets of nodes, contrary to `SouslinSuccessors`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SouslinFans

open SuslinLine BranchSums SouslinSuccessors ConeSystem QagtPartQ2

variable {T : BinarySouslinTree}

/-! ### Closures of countable sets -/

theorem countable_closure {A : Set (X T)} (hA : A.Countable) : (closure A).Countable := by
  have h0 : (T.height '' {t | ∃ y ∈ A, proj y = some t}).Countable := by
    refine Countable.image ?_ _
    refine ((hA.image proj).preimage (Option.some_injective _)).mono ?_
    rintro t ⟨y, hy, hyt⟩
    exact ⟨y, hy, hyt⟩
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable h0
  let K : Set (X T) := insert (Pt.top : Pt T) (A ∪ Pt.node '' {t | T.height t ≤ α})
  have hK : IsClosed K := by
    refine isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun y hy ↦ ?_)
    have hy0 : y ≠ (Pt.top : Pt T) := fun h ↦ hy (Or.inl h)
    have hyA : y ∉ A := fun h ↦ hy (Or.inr (Or.inl h))
    cases y with
    | top => exact (hy0 rfl).elim
    | fan t h ξ => exact ⟨_, singleton_subset_iff.2 hy, isOpen_fan t h ξ, rfl⟩
    | node t =>
      have ht : α < T.height t := not_le.1 fun h ↦ hy (Or.inr (Or.inr ⟨t, h, rfl⟩))
      obtain ⟨s, hs, hst⟩ := T.initial t α ht.le
      refine ⟨Sp.cone Rel (.node t) \ Sp.cone Rel (.node s), ?_,
        (Sp.isClopen_cone _).isOpen.sdiff (Sp.isClopen_cone _).isClosed, T.prefix_refl t,
        fun h : T.Prefix t s ↦ not_le.2 ht (hs ▸ h.1)⟩
      rintro y ⟨hyt, hys⟩ hyK
      obtain ⟨u, hu, hut⟩ := rel_node.1 hyt
      have huα : ¬ T.height u ≤ α := fun h ↦
        hys (rel_node.2 ⟨u, hu, prefix_of_height_le hut hst (hs ▸ h)⟩)
      rcases hyK with rfl | hyA | ⟨v, hv, rfl⟩
      · cases hu
      · exact huα (hα ⟨u, ⟨y, hyA, hu⟩, rfl⟩)
      · cases hu
        exact huα hv
  refine Countable.mono (closure_minimal (fun y hy ↦ Or.inr (Or.inl hy)) hK) ?_
  refine (hA.union (Countable.image ?_ _)).insert _
  have h1 : {t : T.Node | T.height t ≤ α} = ⋃ β ∈ Iic α, {t | T.height t = β} := by
    ext t
    simp
  rw [h1]
  exact (OmegaOne.countable_Iic α).biUnion fun β _ ↦ countable_level β

theorem isOmegaMonolithic (T : BinarySouslinTree) : IsOmegaMonolithic (X T) := by
  intro A hA
  have := (countable_closure hA).to_subtype
  exact ⟨range fun x ↦ {x}, countable_range _, fun U _ x hx ↦
    ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.2 hx⟩⟩

/-! ### Countable tightness -/

/-- Uncountable sets of nodes contain infinite sequences such that no node is above two terms. -/
theorem exists_sequence {Z : Set T.Node} (hZ : ¬ Z.Countable) :
    ∃ z : ℕ → T.Node, (∀ n, z n ∈ Z) ∧ ∀ t m n, T.Prefix (z m) t → T.Prefix (z n) t → m = n := by
  obtain ⟨s, hs⟩ : ∃ s, ∀ t, T.Prefix s t → ∃ z ∈ Z, T.Prefix t z := by
    by_contra! h
    obtain ⟨α, hα⟩ := exists_level (D := {t | ∀ z ∈ Z, ¬ T.Prefix t z})
      (fun s hs t hst z hz h1 ↦ hs z hz (T.prefix_trans hst h1)) fun s ↦ by
        obtain ⟨t, hst, ht⟩ := h s
        exact ⟨t, ht, hst⟩
    refine hZ (Countable.mono (s₂ := ⋃ β ∈ Iic α, {t | T.height t = β}) (fun z hz ↦ ?_)
      ((OmegaOne.countable_Iic α).biUnion fun β _ ↦ countable_level β))
    refine mem_iUnion₂.2 ⟨T.height z, mem_Iic.2 (not_lt.1 fun h1 ↦ ?_), rfl⟩
    exact hα z h1.le z hz (T.prefix_refl z)
  let r (n : ℕ) : T.Node := T.right^[n] s
  have hr (n : ℕ) : r (n + 1) = T.right (r n) := Function.iterate_succ_apply' _ _ _
  have hmono {m n : ℕ} (h : m ≤ n) : T.Prefix (r m) (r n) := by
    induction n, h using Nat.le_induction with
    | base => exact T.prefix_refl _
    | succ n _ ih => exact T.prefix_trans ih (hr n ▸ T.prefix_right _)
  choose z hz hzr using fun n ↦ hs (T.left (r n))
    (T.prefix_trans (hmono (Nat.zero_le n)) (T.prefix_left _))
  have key {t : T.Node} {m n : ℕ} (hmn : m < n) (hm : T.Prefix (z m) t) (hn : T.Prefix (z n) t) :
      False := by
    have h1 : T.Prefix (T.right (r m)) (z n) :=
      T.prefix_trans (hr m ▸ hmono (Nat.succ_le_of_lt hmn))
        (T.prefix_trans (T.prefix_left _) (hzr n))
    exact not_comp_children (hzr m) h1 (Comp.of_prefix hm hn)
  refine ⟨z, hz, fun t m n hm hn ↦ ?_⟩
  rcases lt_trichotomy m n with h | h | h
  · exact (key h hm hn).elim
  · exact h
  · exact (key h hn hm).elim

private theorem tight_node {A : Set (X T)} {t : T.Node} (hA : (Pt.node t : X T) ∈ closure A)
    (htA : (Pt.node t : X T) ∉ A) :
    ∃ C ⊆ A, C.Countable ∧ (Pt.node t : X T) ∈ closure C := by
  by_cases hfin : ∃ h : IsSucc t, {ξ | (Pt.fan t h ξ : X T) ∈ A}.Infinite
  · obtain ⟨h, hinf⟩ := hfin
    let e := hinf.natEmbedding
    refine ⟨range fun n ↦ (Pt.fan t h (e n) : X T), ?_, countable_range _, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact (e n).property
    · refine (mem_closure_iff (X := X T)).2 fun U hU htU ↦ ?_
      have h1 := (finite_fan h hU htU).preimage (f := fun n ↦ (e n : OmegaOne))
        (Subtype.val_injective.comp e.injective).injOn
      obtain ⟨n, hn⟩ := h1.infinite_compl.nonempty
      exact ⟨_, not_not.1 hn, n, rfl⟩
  let F : Set (X T) := {y | y ∈ A ∧ ∃ h ξ, y = Pt.fan t h ξ}
  have hF : F.Finite := by
    by_cases h : IsSucc t
    · have h1 : {ξ | (Pt.fan t h ξ : X T) ∈ A}.Finite := by
        by_contra h2
        exact hfin ⟨h, h2⟩
      refine (h1.image fun ξ ↦ (Pt.fan t h ξ : X T)).subset ?_
      rintro _ ⟨hy, _, ξ, rfl⟩
      exact ⟨ξ, hy, rfl⟩
    · exact finite_empty.subset fun y hy ↦ hy.2.elim fun h1 _ ↦ (h h1).elim
  -- points of `A` in open neighbourhoods outside `F`
  have h1 {U : Set (X T)} (hU : IsOpen U) (htU : (Pt.node t : X T) ∈ U) : ∃ y ∈ U, y ∈ A ∧
      ∀ v, proj y = some v → v = t → y = Pt.node t := by
    obtain ⟨y, ⟨hyU, hyF⟩, hyA⟩ := (mem_closure_iff (X := X T)).1 hA (U \ F) (hU.sdiff hF.isClosed)
      ⟨htU, fun h ↦ htA h.1⟩
    refine ⟨y, hyU, hyA, fun v hv hvt ↦ ?_⟩
    subst hvt
    cases y with
    | top => cases hv
    | node u => cases hv; rfl
    | fan u h ξ =>
      cases hv
      exact (hyF ⟨hyA, h, ξ, rfl⟩).elim
  have hcone := (Sp.isClopen_cone (R := Rel (T := T)) (.node t)).isOpen
  by_cases h0 : ∃ β, β < T.height t
  · have h2 (β : Iio (T.height t)) : ∃ y : Pt T, (y : X T) ∈ A ∧ (∀ v, proj y = some v → v = t →
        y = Pt.node t) ∧ ∃ v, proj y = some v ∧ T.Prefix v t ∧ β.val < T.height v := by
      obtain ⟨s, hs, hst⟩ := T.initial t β.val (le_of_lt β.property)
      obtain ⟨y, ⟨hyt, hys⟩, hyA, hy⟩ := h1
        (hcone.sdiff (Sp.isClopen_cone (R := Rel (T := T)) (.node s)).isClosed)
        ⟨T.prefix_refl t, fun h : T.Prefix t s ↦ not_le.2 (mem_Iio.1 β.property) (hs ▸ h.1)⟩
      obtain ⟨v, hv, hvt⟩ := rel_node.1 hyt
      exact ⟨y, hyA, hy, v, hv, hvt, not_le.1 fun h ↦
        hys (rel_node.2 ⟨v, hv, prefix_of_height_le hvt hst (hs ▸ h)⟩)⟩
    choose b hbA hb v hv hvt hβ using h2
    have : Countable (Iio (T.height t)) := (OmegaOne.countable_Iio _).to_subtype
    refine ⟨range b, range_subset_iff.2 hbA, countable_range b,
      (mem_closure_iff (X := X T)).2 fun U hU htU ↦ ?_⟩
    obtain ⟨β, hβt, hβU⟩ := exists_interval h0 hU htU
    exact ⟨b ⟨β, hβt⟩, hβU _ _ (hv _) (hvt _) (hβ ⟨β, hβt⟩) (hb _ _ (hv _)), mem_range_self _⟩
  · obtain ⟨y, hyt, hyA, hy⟩ := h1 hcone (T.prefix_refl t)
    obtain ⟨v, hv, hvt⟩ := rel_node.1 hyt
    have h3 : v = t := eq_of_prefix hvt (not_lt.1 fun h ↦ h0 ⟨_, h⟩)
    exact (htA (hy v hv h3 ▸ hyA)).elim

private theorem mem_closure_top {B : Set (X T)}
    (hB : ∀ F : Set T.Node, F.Finite → ∃ y ∈ B, ∀ t ∈ F, ¬ Rel (y : Pt T) (.node t)) :
    (Pt.top : X T) ∈ closure B := by
  refine (mem_closure_iff (X := X T)).2 fun U hU hx ↦ ?_
  obtain ⟨Q, hQ, hQt, hQU⟩ := (coneOrder T).exists_finite hU hx
  obtain ⟨y, hy, hyF⟩ := hB {t | ∃ q ∈ Q, proj q = some t}
    (((hQ.image proj).preimage (Option.some_injective _).injOn).subset fun t ⟨q, hq, hqt⟩ ↦
      ⟨q, hq, hqt⟩)
  refine ⟨y, hQU y (rel_top y) fun q hq hyq ↦ ?_, hy⟩
  cases q with
  | top => exact hQt _ hq trivial
  | node t => exact hyF t ⟨_, hq, rfl⟩ hyq
  | fan t h ξ => exact hyF t ⟨_, hq, rfl⟩ (rel_fan.1 hyq ▸ T.prefix_refl t)

private theorem tight_top {A : Set (X T)} (hA : (Pt.top : X T) ∈ closure A)
    (htA : (Pt.top : X T) ∉ A) : ∃ C ⊆ A, C.Countable ∧ (Pt.top : X T) ∈ closure C := by
  have h1 (F : Set T.Node) (hF : F.Finite) : ∃ y ∈ A, ∀ t ∈ F, ¬ Rel (y : Pt T) (.node t) := by
    obtain ⟨y, hyF, hyA⟩ := (mem_closure_iff (X := X T)).1 hA (⋃ t ∈ F, Sp.cone Rel (.node t))ᶜ
      (hF.isClopen_biUnion fun t _ ↦ Sp.isClopen_cone _).compl.isOpen (fun h ↦ by
        obtain ⟨t, _, h⟩ := mem_iUnion₂.1 h
        exact h)
    exact ⟨y, hyA, fun t ht h ↦ hyF (mem_iUnion₂.2 ⟨t, ht, h⟩)⟩
  let Z : Set T.Node := {t | ∃ y ∈ A, proj y = some t}
  have : Nonempty (X T) := ⟨(Pt.top : Pt T)⟩
  choose! b hbA hb using fun (t : T.Node) (ht : t ∈ Z) ↦
    (show ∃ y ∈ A, proj y = some t from ht)
  by_cases hZ : Z.Countable
  · refine ⟨b '' Z, image_subset_iff.2 hbA, hZ.image b, mem_closure_top fun F hF ↦ ?_⟩
    obtain ⟨y, hyA, hy⟩ := h1 F hF
    obtain ⟨t, ht⟩ : ∃ t, proj y = some t := by
      cases y with
      | top => exact (htA hyA).elim
      | node t => exact ⟨t, rfl⟩
      | fan t _ _ => exact ⟨t, rfl⟩
    have htZ : t ∈ Z := ⟨y, hyA, ht⟩
    refine ⟨b t, mem_image_of_mem b htZ, fun s hs h ↦ hy s hs ?_⟩
    obtain ⟨u, hu, hus⟩ := rel_node.1 h
    exact rel_node.2 ⟨u, ht.trans ((hb t htZ).symm.trans hu), hus⟩
  · obtain ⟨z, hz, hzt⟩ := exists_sequence hZ
    refine ⟨range fun n ↦ b (z n), range_subset_iff.2 fun n ↦ hbA _ (hz n), countable_range _,
      mem_closure_top fun F hF ↦ ?_⟩
    by_contra! h2
    have h3 (n : ℕ) : ∃ t ∈ F, T.Prefix (z n) t := by
      obtain ⟨t, ht, h⟩ := h2 _ (mem_range_self n)
      obtain ⟨u, hu, hut⟩ := rel_node.1 h
      obtain rfl : z n = u := Option.some_injective _ ((hb _ (hz n)).symm.trans hu)
      exact ⟨t, ht, hut⟩
    choose t ht htz using h3
    have := hF.to_subtype
    refine not_injective_infinite_finite (fun n ↦ (⟨t n, ht n⟩ : F)) fun m n hmn ↦ ?_
    have h4 : t m = t n := congrArg Subtype.val hmn
    exact hzt (t n) m n (h4 ▸ htz m) (htz n)

instance countablyTightSpace : CountablyTightSpace (X T) := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.2 hxA, countable_singleton x, subset_closure rfl⟩
  cases x with
  | top => exact tight_top hx hxA
  | node t => exact tight_node hx hxA
  | fan t h ξ =>
    obtain ⟨y, hy, hyA⟩ := (mem_closure_iff (X := X T)).1 hx _ (isOpen_fan t h ξ) rfl
    exact (hxA (mem_singleton_iff.1 hy ▸ hyA)).elim

/-! ### The set of `Gδ`-points -/

theorem node_mem_gDeltaPoints {t : T.Node} :
    (Pt.node t : X T) ∈ gDeltaPoints (X T) ↔ ¬ IsSucc t := by
  constructor
  · intro h1 h
    obtain ⟨U, hU, hUt⟩ := isGδ_iff_eq_iInter_nat.1
      (show IsGδ (X := X T) {(Pt.node t : X T)} from h1)
    have h2 (n : ℕ) : (Pt.node t : X T) ∈ U n :=
      mem_iInter.1 (hUt.subset (mem_singleton (Pt.node t : X T))) n
    have h3 : (⋃ n, {ξ | (Pt.fan t h ξ : X T) ∉ U n}).Countable :=
      countable_iUnion fun n ↦ (finite_fan h (hU n) (h2 n)).countable
    obtain ⟨ξ, hξ⟩ : ∃ ξ, ξ ∉ ⋃ n, {ξ | (Pt.fan t h ξ : X T) ∉ U n} := by
      by_contra! h4
      exact not_countable_univ (h3.mono fun ξ _ ↦ h4 ξ)
    have h5 : (Pt.fan t h ξ : X T) ∈ ⋂ n, U n :=
      mem_iInter.2 fun n ↦ not_not.1 fun h6 ↦ hξ (mem_iUnion.2 ⟨n, h6⟩)
    rw [← hUt] at h5
    cases mem_singleton_iff.1 h5
  · intro h
    let S : Set T.Node := {s | T.Prefix s t ∧ s ≠ t}
    have hS : S.Countable := by
      refine MapsTo.countable_of_injOn (f := T.height) (t := Iic (T.height t))
        (fun s hs ↦ mem_Iic.2 hs.1.1) ?_ (OmegaOne.countable_Iic _)
      exact fun s hs s' hs' h1 ↦ eq_of_prefix (prefix_of_height_le hs.1 hs'.1 h1.le) h1.ge
    have h1 : ({(Pt.node t : X T)} : Set (X T)) =
        Sp.cone Rel (.node t) ∩ ⋂ s ∈ S, (Sp.cone Rel (.node s))ᶜ := by
      refine Subset.antisymm (singleton_subset_iff.2 ⟨T.prefix_refl t, mem_iInter₂.2 fun s hs h1 ↦
        hs.2 (eq_of_prefix hs.1 (And.left h1))⟩) fun y hy ↦ ?_
      obtain ⟨u, hu, hut⟩ := rel_node.1 hy.1
      have h2 : u = t := by
        by_contra hne
        exact mem_iInter₂.1 hy.2 u ⟨hut, hne⟩ (rel_node.2 ⟨u, hu, T.prefix_refl u⟩)
      subst h2
      cases y with
      | top => cases hu
      | node v => cases hu; rfl
      | fan v hv ξ => cases hu; exact (h hv).elim
    change IsGδ (X := X T) {(Pt.node t : X T)}
    rw [h1]
    exact (Sp.isClopen_cone _).isOpen.isGδ.inter
      (IsGδ.biInter hS fun s _ ↦ (Sp.isClopen_cone _).compl.isOpen.isGδ)

theorem dense_gDeltaPoints (T : BinarySouslinTree) : Dense (gDeltaPoints (X T)) := by
  refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
  obtain ⟨y, hy, hyU⟩ := (coneOrder T).exists_isolated hne
  refine ⟨y, hy, ?_⟩
  change IsGδ {y}
  rw [← hyU]
  exact (hU.inter (Sp.isClopen_cone _).isOpen).isGδ

theorem not_isCechComplete (T : BinarySouslinTree) : ¬ IsCechComplete (gDeltaPoints (X T)) := by
  rintro ⟨_, h⟩
  have : CechCompleteSpace (gDeltaPoints (X T)) :=
    (cechComplete_iff_isGδ isDenseEmbedding_stoneCechUnit).2 h
  have h1 := CechCompleteSpace.isGδ_range (dense_gDeltaPoints T).isDenseEmbedding_val
  rw [Subtype.range_val] at h1
  obtain ⟨U, hU, hUG⟩ := isGδ_iff_eq_iInter_nat.1 h1
  refine not_iUnion (C := fun n ↦ {t : T.Node | (Pt.node t : X T) ∉ U n}) (fun n t h0 ht htU ↦ ?_)
    fun t ↦ ?_
  · obtain ⟨β, hβ, hy⟩ := exists_interval h0 (hU n) htU
    obtain ⟨v, hv, hvt, hβv⟩ := ht β hβ
    exact hv (hy (.node v) v rfl hvt hβv fun h ↦ h ▸ rfl)
  · rw [← not_iff_not, ← node_mem_gDeltaPoints, hUG]
    refine mem_iInter.trans ⟨fun h ⟨n, hn⟩ ↦ hn (h n), fun h n ↦ ?_⟩
    exact not_not.1 fun hn ↦ h ⟨n, hn⟩

/-- TBE-OP-3047: if there is a Souslin tree, the set of `Gδ`-points of a scattered compact
Hausdorff `ω`-monolithic space of countable tightness need not be Čech-complete. -/
theorem not_op3047_of_souslinTree (h : ExistsBinarySouslinTree) :
    ¬ TkachukScatteredOmegaMonolithicCtFcCechComplete := by
  obtain ⟨T⟩ := h
  exact fun h' ↦ not_isCechComplete T (h' (X T) inferInstance inferInstance inferInstance
    (isOmegaMonolithic T) inferInstance)

end TopologyByExample.OpenProblems.Resolved.SouslinFans
