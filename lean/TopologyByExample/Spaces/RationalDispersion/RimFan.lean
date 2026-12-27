/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalDispersion.Retained
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Spaces.RationalDispersion.Rim
public import Mathlib.Topology.Separation.Regular

/-!
# Discrete frontiers in the fan

The regions above and below a wall have discrete frontiers on the fan.
Inside clopen cylinders these regions give arbitrarily small neighbourhoods.
At the apex compactness of the column space makes a single low wall enough.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.RationalDispersion

/-! ## The fan and its punctured subspace

Map a column to a ray in the plane and identify the points at height
zero. A lift to the original product is continuous away from the apex.
In the product every connected subset lies in a single vertical, and
the omitted heights are dense in that vertical.
-/

section

namespace Pattern

variable (P : Pattern)

/-- Map a column onto its corresponding ray. -/
def cone (p : C × ℝ) : ℝ × ℝ := (p.2, P.height 0 p.1 * p.2)

theorem cone_cont : Continuous P.cone :=
  continuous_snd.prodMk (((P.cont _).comp continuous_fst).mul continuous_snd)

theorem cone_zero (x : C) : P.cone (x, 0) = (0, 0) := by simp [cone]

theorem cone_eq {p q : C × ℝ} (h : P.cone p = P.cone q) (hp : p.2 ≠ 0) : p = q := by
  have he : p.2 = q.2 := congrArg Prod.fst h
  have hs : P.height 0 p.1 * p.2 = P.height 0 q.1 * q.2 := congrArg Prod.snd h
  rw [← he] at hs
  exact Prod.ext (P.inj _ (mul_right_cancel₀ hp hs)) he

/-- The retained points together with the common apex. -/
def fan := P.cone '' P.strand

/-- A representative before collapsing the points of height zero. -/
def lift (p : P.fan) : C × ℝ := p.property.choose

theorem lift_in (p : P.fan) : P.lift p ∈ P.strand := p.property.choose_spec.1

theorem cone_lift (p : P.fan) : P.cone (P.lift p) = p.val := p.property.choose_spec.2

theorem lift_injective : Injective P.lift := by
  intro p q he
  exact Subtype.ext ((P.cone_lift p).symm.trans ((congrArg _ he).trans (P.cone_lift q)))

/-- The common apex. -/
def apex : P.fan := ⟨(0, 0), (default, 0), P.bottom _, P.cone_zero _⟩

theorem apex_iff (p : P.fan) : p = P.apex ↔ (P.lift p).2 = 0 := by
  constructor
  · rintro rfl
    exact congrArg Prod.fst (P.cone_lift P.apex)
  intro h
  apply Subtype.ext
  rw [← P.cone_lift p]
  exact (show P.cone (P.lift p) = P.cone ((P.lift p).1, 0) by
    rw [← h]).trans (P.cone_zero _)

theorem nontrivial : Nontrivial P.fan := by
  let p : P.fan := ⟨_, mem_image_of_mem _ (P.retained 0 0)⟩
  exact ⟨p, P.apex, fun he ↦ (P.mid_pos 0 0).ne'
    (congrArg (fun q : P.fan ↦ q.val.1) he)⟩

theorem lift_open {U : Set (C × ℝ)} (ho : IsOpen U)
    (hz : ∀ c d : C, (c, 0) ∈ U → (d, 0) ∈ U) : IsOpen (P.lift ⁻¹' U) := by
  let f (q : P.fan × C) := (q.2, q.1.val.1)
  have hf : Continuous f := continuous_snd.prodMk
    ((continuous_subtypeVal.comp continuous_fst).fst)
  let S := {q : P.fan × C | P.cone (f q) = q.1.val} ∩ f ⁻¹' Uᶜ
  have hs : IsClosed S := (isClosed_eq (P.cone_cont.comp hf)
    (continuous_subtypeVal.comp continuous_fst)).inter (ho.isClosed_compl.preimage hf)
  have he : P.lift ⁻¹' U = (Prod.fst '' S)ᶜ := by
    ext p
    constructor
    · rintro hp ⟨⟨p, c⟩, ⟨he, hn⟩, rfl⟩
      have he' : P.cone (P.lift p) = P.cone (f (p, c)) := (P.cone_lift p).trans he.symm
      apply hn
      by_cases h : (P.lift p).2 = 0
      · have hp' : ((P.lift p).1, 0) ∈ U := by rw [← h]; exact hp
        have he₀ : p.val.1 = 0 := (congrArg Prod.fst (P.cone_lift p)).symm.trans h
        exact show (c, p.val.1) ∈ U from he₀.symm ▸ hz _ c hp'
      exact (P.cone_eq he' h) ▸ (show P.lift p ∈ U from hp)
    intro hp
    by_contra hn
    have h : f (p, (P.lift p).1) = P.lift p :=
      Prod.ext rfl (congrArg Prod.fst (P.cone_lift p)).symm
    exact hp ⟨(p, (P.lift p).1), ⟨(congrArg P.cone h).trans (P.cone_lift _),
      show f (p, (P.lift p).1) ∉ U from h.symm ▸ hn⟩, rfl⟩
  rw [he]
  exact (isClosedMap_fst_of_compactSpace _ hs).isOpen_compl

theorem lift_cont : ContinuousOn P.lift ({P.apex} : Set P.fan)ᶜ := by
  refine continuousOn_iff'.mpr fun U ho ↦ ?_
  let V := U ∩ {p : C × ℝ | 0 < p.2}
  have hv : IsOpen V := ho.inter (isOpen_lt continuous_const continuous_snd)
  refine ⟨_, P.lift_open hv (fun c d h ↦ (lt_irrefl (0 : ℝ) h.2).elim), ?_⟩
  refine Subset.antisymm ?_ fun p hp ↦ ⟨hp.1.1, hp.2⟩
  rintro p ⟨hp, hp'⟩
  have h : (P.lift p).2 ≠ 0 := fun he ↦ hp' ((P.apex_iff p).mpr he)
  exact ⟨⟨hp, (P.lift_in p).1.lt_of_ne h.symm⟩, hp'⟩

theorem strand_disconnected : IsTotallyDisconnected P.strand := by
  intro S hs hc
  have ht := (hc.image Prod.fst continuous_fst.continuousOn).subsingleton
  have h := (hc.image Prod.snd continuous_snd.continuousOn).ordConnected
  have he {p q : C × ℝ} (hp : p ∈ S) (hq : q ∈ S) : ¬p.2 < q.2 := by
    intro hlt
    obtain ⟨r, hr, hn⟩ := P.missing (x := p.1) (hs hp).1 hlt
    obtain ⟨z, hz, hz'⟩ := h.out (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
      (Ioo_subset_Icc_self hr)
    have he : z.1 = p.1 := ht (mem_image_of_mem _ hz) (mem_image_of_mem _ hp)
    exact hn ((show z = (p.1, r) from Prod.ext he hz') ▸ hs hz)
  exact fun p hp q hq ↦ Prod.ext (ht (mem_image_of_mem _ hp) (mem_image_of_mem _ hq))
    (le_antisymm (le_of_not_gt (he hq hp)) (le_of_not_gt (he hp hq)))

theorem punctured : TotallyDisconnectedSpace ↥(({P.apex} : Set P.fan)ᶜ) := by
  apply totallyDisconnectedSpace_subtype_iff.mpr
  refine isTotallyDisconnected_of_image P.lift_cont P.lift_injective ?_
  exact fun S hs ↦ P.strand_disconnected S
    (hs.trans (image_subset_iff.mpr fun p _ ↦ P.lift_in p))

end Pattern

end

variable {X : Type} [TopologicalSpace X]

private theorem frontier_neither {A B : Set X} (ha : IsOpen A) (hb : IsOpen B)
    (hd : Disjoint A B) : frontier A ⊆ (A ∪ B)ᶜ := by
  rw [ha.frontier_eq]
  intro x hx h
  exact h.elim hx.2 (disjoint_left.mp (hd.closure_left hb) hx.1)

private theorem thin_inter {A B : Set X} (ha : Thin (frontier A)) (hb : Thin (frontier B)) :
    Thin (frontier (A ∩ B)) :=
  (ha.union hb).mono ((frontier_inter_subset A B).trans
    (union_subset_union inter_subset_left inter_subset_right))

private theorem cylinder {x : C} {U : Set C} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ D, IsClopen D ∧ x ∈ D ∧ D ⊆ U := by
  obtain ⟨I, V, hV, hs⟩ := isOpen_pi_iff.mp ho x hx
  exact ⟨_, ⟨isClosed_set_pi fun _ _ ↦ isClosed_discrete _,
    isOpen_set_pi I.finite_toSet fun _ _ ↦ isOpen_discrete _⟩,
    fun i hi ↦ (hV i hi).2, hs⟩

namespace Pattern

variable (P : Pattern)

theorem wall_thin (i : ℕ) : Thin (P.lift ⁻¹' P.wall i) := by
  intro p
  by_cases h : P.lift p ∈ P.wall i
  · obtain ⟨U, ho, hp, he⟩ := P.isolated i (P.lift_in p) h
    have hz : (P.lift p).2 ≠ 0 := by
      intro h'
      apply h
      left
      intro t _
      exact h'.trans_lt (P.positive _ _)
    let W := U ∩ {q : C × ℝ | q.2 ≠ 0}
    have hw : IsOpen W := ho.inter (isClosed_eq continuous_snd continuous_const).isOpen_compl
    refine ⟨_, (P.lift_open hw (fun _ _ h' ↦ (h'.2 rfl).elim)).mem_nhds ⟨hp, hz⟩,
      (finite_singleton p).subset ?_⟩
    exact fun q hq ↦ P.lift_injective (he _ (P.lift_in q) hq.2.1 hq.1)
  have ho := P.lift_open (P.wall_closed i).isOpen_compl
    (fun _ _ _ h' ↦ h' (Or.inl fun t _ ↦ P.positive i t))
  refine ⟨_, ho.mem_nhds h, finite_empty.subset ?_⟩
  exact fun _ hx ↦ hx.2 hx.1

theorem below_lift (i : ℕ) : IsOpen (P.lift ⁻¹' P.below i) :=
  P.lift_open (P.below_open i) (fun _ _ _ t _ ↦ P.positive i t)

theorem above_lift (i : ℕ) : IsOpen (P.lift ⁻¹' P.above i) := by
  refine P.lift_open (P.above_open i) ?_
  intro c d h
  obtain ⟨t, ht⟩ := P.allows_exists i c
  exact ((P.positive i t).asymm (h t ht)).elim

theorem below_frontier (i : ℕ) : Thin (frontier (P.lift ⁻¹' P.below i)) :=
  (P.wall_thin i).mono (frontier_neither (P.below_lift i) (P.above_lift i)
    (disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp (P.apart i) hx hy))

theorem above_frontier (i : ℕ) : Thin (frontier (P.lift ⁻¹' P.above i)) := by
  apply (P.wall_thin i).mono
  have h := frontier_neither (P.above_lift i) (P.below_lift i)
    (disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp (P.apart i) hy hx)
  rw [union_comm] at h
  exact h

/-- A bundle of punctured columns. -/
def tube (D : Set C) : Set P.fan := P.lift ⁻¹' (D ×ˢ Ioi 0)

theorem tube_open {D : Set C} (hd : IsOpen D) : IsOpen (P.tube D) :=
  P.lift_open (hd.prod isOpen_Ioi) (fun _ _ h ↦ (lt_irrefl (0 : ℝ) h.2).elim)

theorem tube_frontier {D : Set C} (hd : IsClopen D) : Thin (frontier (P.tube D)) := by
  have h := frontier_neither (P.tube_open hd.isOpen) (P.tube_open hd.isClosed.isOpen_compl)
    (disjoint_left.mpr fun _ hx hy ↦ hy.1 hx.1)
  have hs : frontier (P.tube D) ⊆ {P.apex} := by
    intro p hp
    apply (P.apex_iff p).mpr
    by_contra he
    have hpos := (P.lift_in p).1.lt_of_ne (Ne.symm he)
    by_cases hc : (P.lift p).1 ∈ D
    · exact h hp (Or.inl ⟨hc, hpos⟩)
    exact h hp (Or.inr ⟨hc, hpos⟩)
  exact fun _ ↦ ⟨univ, univ_mem, (finite_singleton _).subset (inter_subset_left.trans hs)⟩


private theorem apex_basis {O : Set (C × ℝ)} (ho : IsOpen O)
    (hz : ∀ c, (c, 0) ∈ O) :
    ∃ U : Set P.fan, IsOpen U ∧ P.apex ∈ U ∧ U ⊆ P.lift ⁻¹' O ∧ Thin (frontier U) := by
  have he : (0 : ℝ) ∈ (Prod.snd '' Oᶜ)ᶜ := by
    rintro ⟨⟨c, _⟩, hc, rfl⟩
    exact hc (hz c)
  obtain ⟨a, b, ⟨ha, hb⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((isClosedMap_snd_of_compactSpace _ ho.isClosed_compl).isOpen_compl.mem_nhds he)
  obtain ⟨i, hi⟩ := P.inside le_rfl hb
  refine ⟨_, P.below_lift i, ?_, ?_, P.below_frontier i⟩
  · intro t _
    exact ((P.apex_iff _).mp rfl).trans_lt (P.positive _ _)
  intro q hq
  obtain ⟨t, ht⟩ := P.allows_exists i (P.lift q).1
  have hm : (P.lift q).2 ∈ Ioo a b :=
    ⟨ha.trans_le (P.lift_in q).1, (hq t ht).trans (hi t).2⟩
  exact Classical.byContradiction fun hn ↦ hsub hm ⟨P.lift q, hn, rfl⟩

private theorem positive_basis {O : Set (C × ℝ)} (ho : IsOpen O)
    {p : P.fan} (hp : P.lift p ∈ O) (hpos : 0 < (P.lift p).2) :
    ∃ U : Set P.fan, IsOpen U ∧ p ∈ U ∧ U ⊆ P.lift ⁻¹' O ∧ Thin (frontier U) := by
  obtain ⟨D, W, hd, hw, hx, hr, hs⟩ := isOpen_prod_iff.mp ho _ _ hp
  obtain ⟨E, he, hx', he'⟩ := cylinder hd hx
  obtain ⟨a, b, ⟨ha, hb⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hw.mem_nhds hr)
  obtain ⟨i, hi⟩ := P.inside (le_max_left _ _) (max_lt hpos ha)
  obtain ⟨j, hj⟩ := P.inside hpos.le hb
  refine ⟨_, (P.tube_open he.isOpen).inter ((P.above_lift i).inter (P.below_lift j)),
    ⟨⟨hx', hpos⟩, fun t _ ↦ (hi t).2, fun t _ ↦ (hj t).1⟩, ?_,
    thin_inter (P.tube_frontier he) (thin_inter (P.above_frontier i) (P.below_frontier j))⟩
  rintro q ⟨hq, ha', hb'⟩
  obtain ⟨t, ht⟩ := P.allows_exists i (P.lift q).1
  obtain ⟨u, hu⟩ := P.allows_exists j (P.lift q).1
  exact hs ⟨he' hq.1, hsub ⟨((le_max_right _ _).trans_lt (hi t).1).trans (ha' t ht),
    (hb' u hu).trans (hj u).2⟩⟩

theorem rim : Rim P.fan := by
  intro p W hw
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset hw
  obtain ⟨O, ho, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
  have hp : p.val ∈ O := show p ∈ (Subtype.val : P.fan → _) ⁻¹' O from
    he.symm ▸ mem_interior_iff_mem_nhds.mpr hk
  have hm : ∃ U : Set P.fan, IsOpen U ∧ p ∈ U ∧ U ⊆ P.lift ⁻¹' (P.cone ⁻¹' O) ∧
      Thin (frontier U) := by
    by_cases h : p = P.apex
    · subst p
      exact P.apex_basis (ho.preimage P.cone_cont) fun c ↦
        show P.cone (c, 0) ∈ O by rw [P.cone_zero]; exact hp
    apply P.positive_basis (ho.preimage P.cone_cont)
    · rw [mem_preimage, P.cone_lift]
      exact hp
    exact (P.lift_in p).1.lt_of_ne (fun h' ↦ h ((P.apex_iff _).mpr h'.symm))
  obtain ⟨U, hu, hx, hU, hf⟩ := hm
  refine ⟨U, hu, hx, (closure_minimal ?_ hc).trans hs, hf⟩
  intro q hq
  have hq' : P.cone (P.lift q) ∈ O := hU hq
  rw [P.cone_lift] at hq'
  have hi : q ∈ interior K := he ▸ (show q ∈ (Subtype.val : P.fan → _) ⁻¹' O from hq')
  exact interior_subset hi

end Pattern

end TopologyByExample.RationalDispersion
