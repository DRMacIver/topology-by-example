/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MarkerRigidity
public import TopologyByExample.Theorems.MarkerPiece
public import TopologyByExample.Theorems.PolishBaseEmbedding
public import TopologyByExample.Theorems.NormInfinityExtension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.BiconnectedFiniteRemoval
public import TopologyByExample.Theorems.ErdosInfinityBranches

/-!
# The marked railway tree over a Polish base

Let `Z` be a nonempty infinite completely metrizable separable totally separated space. Embed `Z`
in the unit ball of `ℓ^∞` with `G_δ` range; this is the root piece. Every other node `μ` carries a
copy of the marker piece of size `size μ = encode μ + 2` (`MarkerPiece.piece`), and the children of
each piece are attached along an injective sequence with dense tails avoiding the marker.

* `data`, `marking`: the tree datum and its marking.
* `W`: the railway tree, a rigid (`rigidSpace_W`), totally disconnected
  (`totallyDisconnectedSpace_W`), separable, `G_δ` subspace of `ℓ¹` in which every nonempty clopen
  set is unbounded (`exists_norm_gt`); `rootEmb` embeds `Z` as a bounded closed subspace.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric Function
open scoped lp ENNReal

namespace TopologyByExample.MarkerSpace

open MarkerTree MarkerPiece

/-- The ambient space of the base. -/
abbrev VZ := ℓ^∞(ℕ, ℝ)

/-- The space of values of the tree. -/
abbrev V := VZ × VP

/-- The size of the marker of a non-root node. -/
def size (μ : List ℕ) : ℕ := Encodable.encode μ + 2

theorem two_le_size (μ : List ℕ) : 2 ≤ size μ := Nat.le_add_left 2 _

theorem size_injective : Injective size := fun _ _ h ↦
  Encodable.encode_injective (Nat.add_right_cancel h)

/-! ### Attachments in a marker piece -/

theorem finite_R (m : ℕ) : (R m).Finite :=
  (((Set.finite_Icc 1 (m - 1)).image _).insert 0).image _

theorem perfect_piece {m : ℕ} (hm : 2 ≤ m) {p : VP} (hp : p ∈ piece m) :
    p ∈ closure (piece m \ {p}) := by
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨q, hq, hqp, hd⟩ := exists_ne_near hm hp hε
  exact ⟨q, ⟨hq, hqp⟩, by rwa [dist_comm]⟩

theorem exists_attPiece (m : ℕ) : ∃ a : ℕ → VP, 2 ≤ m → Injective a ∧
    (∀ n, a n ∈ piece m ∧ a n ∉ R m) ∧ ∀ p ∈ piece m, ∀ n, p ∈ closure (a '' Ici n) := by
  by_cases hm : 2 ≤ m
  · obtain ⟨a, ha⟩ := PolishBaseEmbedding.exists_seq_dense_tail ⟨0, zero_mem_piece⟩
      isSeparable_piece (fun _ hp ↦ perfect_piece hm hp) (finite_R m)
    exact ⟨a, fun _ ↦ ha⟩
  · exact ⟨0, fun h ↦ (hm h).elim⟩

/-- The attachment points of the children of a marker piece. -/
def attPiece (m : ℕ) : ℕ → VP := Classical.choose (exists_attPiece m)

theorem attPiece_spec {m : ℕ} (hm : 2 ≤ m) : Injective (attPiece m) ∧
    (∀ n, attPiece m n ∈ piece m ∧ attPiece m n ∉ R m) ∧
      ∀ p ∈ piece m, ∀ n, p ∈ closure (attPiece m '' Ici n) :=
  Classical.choose_spec (exists_attPiece m) hm

/-! ### Transfer between a marker piece and its copy in `V` -/

/-- Forget the zero base coordinate. -/
def toP {m : ℕ} (p : (({0} : Set VZ) ×ˢ piece m : Set V)) : piece m := ⟨p.val.2, p.property.2⟩

/-- Add the zero base coordinate. -/
def ofP {m : ℕ} (q : piece m) : (({0} : Set VZ) ×ˢ piece m : Set V) :=
  ⟨(0, q.val), rfl, q.property⟩

theorem continuous_toP {m : ℕ} : Continuous (toP (m := m)) :=
  (continuous_snd.comp continuous_subtypeVal).subtype_mk _

theorem continuous_ofP {m : ℕ} : Continuous (ofP (m := m)) :=
  ((continuous_const.prodMk continuous_id).comp continuous_subtypeVal).subtype_mk _

theorem ofP_toP {m : ℕ} (p : (({0} : Set VZ) ×ˢ piece m : Set V)) : ofP (toP p) = p := by
  apply Subtype.ext
  exact Prod.ext p.property.1.symm rfl

theorem sep_cons {m : ℕ} (hm : 2 ≤ m) (p q : (({0} : Set VZ) ×ˢ piece m : Set V)) (hpq : p ≠ q)
    (hR : ¬(p.val ∈ ({0} : Set VZ) ×ˢ R m ∧ q.val ∈ ({0} : Set VZ) ×ˢ R m)) :
    ∃ S : Set (({0} : Set VZ) ×ˢ piece m : Set V), IsClopen S ∧ p ∈ S ∧ q ∉ S := by
  have hne : toP p ≠ toP q := fun h ↦ hpq (by rw [← ofP_toP p, h, ofP_toP])
  have hR' : ¬((toP p).val ∈ R m ∧ (toP q).val ∈ R m) := fun h ↦
    hR ⟨⟨p.property.1, h.1⟩, ⟨q.property.1, h.2⟩⟩
  obtain ⟨S, hS, hpS, hqS⟩ := MarkerPiece.sep hm hne hR'
  exact ⟨toP ⁻¹' S, hS.preimage continuous_toP, hpS, hqS⟩

theorem insep_cons {m : ℕ} (hm : 2 ≤ m) (p q : (({0} : Set VZ) ×ˢ piece m : Set V))
    (hp : p.val ∈ ({0} : Set VZ) ×ˢ R m) (hq : q.val ∈ ({0} : Set VZ) ×ˢ R m)
    (S : Set (({0} : Set VZ) ×ˢ piece m : Set V)) (hS : IsClopen S) (hpS : p ∈ S) : q ∈ S := by
  have h := MarkerPiece.insep hm (p := toP p) (q := toP q) hp.2 hq.2 (hS.preimage continuous_ofP)
    (by rw [mem_preimage, ofP_toP]; exact hpS)
  rwa [mem_preimage, ofP_toP] at h

/-! ### The tree over the base -/

variable (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z] [SeparableSpace Z]

/-- A bounded embedding of the base with `G_δ` range. -/
def emb : Z → VZ := Classical.choose (PolishBaseEmbedding.exists_isGδ_embedding Z)

theorem isEmbedding_emb : IsEmbedding (emb Z) :=
  (Classical.choose_spec (PolishBaseEmbedding.exists_isGδ_embedding Z)).1

theorem isGδ_range_emb : IsGδ (range (emb Z)) :=
  (Classical.choose_spec (PolishBaseEmbedding.exists_isGδ_embedding Z)).2.1

theorem norm_emb_lt (z : Z) : ‖emb Z z‖ < 1 :=
  (Classical.choose_spec (PolishBaseEmbedding.exists_isGδ_embedding Z)).2.2 z

variable [Infinite Z]

theorem exists_attRoot : ∃ a : ℕ → VZ, Injective a ∧ (∀ n, a n ∈ range (emb Z)) ∧
    range (emb Z) ⊆ closure (range a) :=
  PolishBaseEmbedding.exists_seq_dense (infinite_range_of_injective (isEmbedding_emb Z).injective)
    (isSeparable_range (isEmbedding_emb Z).continuous)

/-- The attachment points of the children of the root. -/
def attRoot : ℕ → VZ := Classical.choose (exists_attRoot Z)

theorem attRoot_spec : Injective (attRoot Z) ∧ (∀ n, attRoot Z n ∈ range (emb Z)) ∧
    range (emb Z) ⊆ closure (range (attRoot Z)) :=
  Classical.choose_spec (exists_attRoot Z)

/-- The pieces of the tree. -/
def piece' : List ℕ → Set V
  | [] => range (emb Z) ×ˢ {0}
  | k :: ν => ({0} : Set VZ) ×ˢ piece (size (k :: ν))

/-- The attachment points of the tree. -/
def att' : List ℕ → ℕ → V
  | [] => fun n ↦ (attRoot Z n, 0)
  | k :: ν => fun n ↦ (0, attPiece (size (k :: ν)) n)

/-- The tree datum over the base. -/
def data : Data V where
  piece := piece' Z
  att := att' Z
  zero_mem k ν := ⟨rfl, zero_mem_piece⟩
  att_mem ν k := by
    cases ν with
    | nil => exact ⟨(attRoot_spec Z).2.1 k, rfl⟩
    | cons j μ => exact ⟨rfl, ((attPiece_spec (two_le_size _)).2.1 k).1⟩
  att_injective ν := by
    cases ν with
    | nil => exact fun a b h ↦ (attRoot_spec Z).1 (congrArg Prod.fst h)
    | cons j μ => exact fun a b h ↦ (attPiece_spec (two_le_size _)).1 (congrArg Prod.snd h)
  att_ne_zero k ν j h := by
    have : attPiece (size (k :: ν)) j = 0 := congrArg Prod.snd h
    exact ((attPiece_spec (two_le_size (k :: ν))).2.1 j).2 (this ▸ zero_mem_R)

omit [IsCompletelyMetrizableSpace Z] [SeparableSpace Z] [Infinite Z] in
/-- The markers of the tree. -/
def R' : List ℕ → Set V
  | [] => ∅
  | k :: ν => ({0} : Set VZ) ×ˢ R (size (k :: ν))

/-- The base point of the root piece. -/
def rootPt (p : ((data Z).piece [] : Set V)) : Z :=
  (isEmbedding_emb Z).toHomeomorph.symm ⟨p.val.1, p.property.1⟩

theorem continuous_rootPt : Continuous (rootPt Z) :=
  (isEmbedding_emb Z).toHomeomorph.symm.continuous.comp
    ((continuous_fst.comp continuous_subtypeVal).subtype_mk _)

theorem emb_rootPt (p : ((data Z).piece [] : Set V)) : emb Z (rootPt Z p) = p.val.1 := by
  have := congrArg Subtype.val ((isEmbedding_emb Z).toHomeomorph.apply_symm_apply
    ⟨p.val.1, p.property.1⟩)
  rwa [IsEmbedding.toHomeomorph_apply_coe] at this

/-- The marking of the tree. -/
def marking [TotallySeparatedSpace Z] : Marking (data Z) where
  R := R'
  m := size
  R_nil := rfl
  R_subset ν := by
    cases ν with
    | nil => exact empty_subset _
    | cons k μ => exact prod_mono subset_rfl R_subset_piece
  zero_mem_R k ν := ⟨rfl, zero_mem_R⟩
  att_not_mem ν k := by
    cases ν with
    | nil => exact notMem_empty _
    | cons j μ => exact fun h ↦ ((attPiece_spec (two_le_size _)).2.1 k).2 h.2
  sep ν p q hpq hR := by
    cases ν with
    | nil =>
      have hne : rootPt Z p ≠ rootPt Z q := by
        intro h
        apply hpq
        apply Subtype.ext
        refine Prod.ext ?_ (p.property.2.trans q.property.2.symm)
        rw [← emb_rootPt, ← emb_rootPt, h]
      obtain ⟨T, hT, hpT, hqT⟩ := exists_isClopen_of_totally_separated hne
      exact ⟨rootPt Z ⁻¹' T, hT.preimage (continuous_rootPt Z), hpT, hqT⟩
    | cons k μ => exact sep_cons (two_le_size _) p q hpq hR
  insep ν p q hp hq S hS hpS := by
    cases ν with
    | nil => exact (notMem_empty _ hp).elim
    | cons k μ => exact insep_cons (two_le_size _) p q hp hq S hS hpS
  ncard_eq k ν := by
    change (({0} : Set VZ) ×ˢ R (size (k :: ν))).ncard = size (k :: ν)
    rw [singleton_prod, ncard_image_of_injective _ (Prod.mk_right_injective 0),
      ncard_R (two_le_size _)]
  two_le k ν := two_le_size _
  m_injective k ν k' ν' h := size_injective h
  norm_le k ν r hr := by
    rw [Prod.norm_def, max_le_iff]
    refine ⟨?_, norm_le_of_mem_R (two_le_size _) hr.2⟩
    rw [hr.1, norm_zero]; positivity
  dense_nil p hp := by
    obtain ⟨hp1, hp2⟩ := hp
    have hcl := mem_closure_image (f := fun x : VZ ↦ (x, (0 : VP)))
      (continuous_id.prodMk continuous_const).continuousAt ((attRoot_spec Z).2.2 hp1)
    rw [← range_comp] at hcl
    have hp' : p = (p.1, (0 : VP)) := Prod.ext rfl hp2
    rw [hp']
    exact hcl
  dense_cons k ν p hp n := by
    obtain ⟨hp1, hp2⟩ := hp
    have hcl := mem_closure_image (f := fun x : VP ↦ ((0 : VZ), x))
      (continuous_const.prodMk continuous_id).continuousAt
      ((attPiece_spec (two_le_size (k :: ν))).2.2 p.2 hp2 n)
    rw [image_image] at hcl
    have hp' : p = ((0 : VZ), p.2) := Prod.ext hp1 rfl
    rw [hp']
    exact hcl

/-! ### The railway tree `W` -/

/-- The railway tree over the base. -/
abbrev W : Type _ := (data Z).carrier

theorem isGδ_piece' (ν : List ℕ) : IsGδ ((data Z).piece ν) := by
  cases ν with
  | nil =>
    exact ((isGδ_range_emb Z).preimage continuous_fst).inter
      (isClosed_singleton.isGδ.preimage continuous_snd)
  | cons k μ =>
    exact (isClosed_singleton.isGδ.preimage continuous_fst).inter
      ((isGδ_piece (two_le_size _)).preimage continuous_snd)

theorem isSeparable_piece' (ν : List ℕ) : IsSeparable ((data Z).piece ν) := by
  cases ν with
  | nil =>
    change IsSeparable (range (emb Z) ×ˢ ({0} : Set VP))
    rw [prod_singleton]
    exact (isSeparable_range (isEmbedding_emb Z).continuous).image
      (continuous_id.prodMk continuous_const)
  | cons k μ =>
    change IsSeparable (({0} : Set VZ) ×ˢ piece (size (k :: μ)))
    rw [singleton_prod]
    exact isSeparable_piece.image (continuous_const.prodMk continuous_id)

theorem isGδ_W : IsGδ (data Z).carrier := (data Z).isGδ_carrier (isGδ_piece' Z)

theorem isSeparable_W : IsSeparable (data Z).carrier :=
  (data Z).isSeparable_carrier (isSeparable_piece' Z)

instance : SeparableSpace (W Z) := (isSeparable_W Z).separableSpace

/-- A point of the tree in the root piece. -/
def rootEmb (z : Z) : W Z :=
  (data Z).vecMap [] ⟨(emb Z z, 0), ⟨z, rfl⟩, rfl⟩

theorem norm_rootEmb (z : Z) : ‖(rootEmb Z z).val‖ < 1 := by
  change ‖lp.single (E := fun _ : List ℕ ↦ V) 1 [] (emb Z z, (0 : VP))‖ < 1
  rw [lp.norm_single (by norm_num), Prod.norm_def, norm_zero,
    max_eq_left (norm_nonneg _)]
  exact norm_emb_lt Z z

theorem isClosedEmbedding_rootEmb : IsClosedEmbedding (rootEmb Z) := by
  have he : IsEmbedding fun z ↦ (data Z).vec [] (emb Z z, (0 : VP)) :=
    ((data Z).isometry_vec []).isEmbedding.comp
      ((isEmbedding_prodMkLeft (0 : VP)).comp (isEmbedding_emb Z))
  refine ⟨he.codRestrict _ fun z ↦ (rootEmb Z z).property, ?_⟩
  have heq : range (rootEmb Z) = {x : W Z | x.val = (data Z).vec [] (x.val [])} := by
    ext x
    constructor
    · rintro ⟨z, rfl⟩
      change (data Z).vec [] _ = (data Z).vec [] ((data Z).vec [] _ [])
      rw [Data.vec_apply_self]
    · intro hx
      obtain ⟨⟨z, hz⟩, h0⟩ := (x.property []).1
      refine ⟨z, Subtype.ext ?_⟩
      change (data Z).vec [] _ = x.val
      rw [hx]
      congr 1
      exact Prod.ext hz h0.symm
  rw [heq]
  exact isClosed_eq continuous_subtypeVal
    (((data Z).continuous_vec []).comp ((continuous_coord []).comp continuous_subtypeVal))

instance : Nonempty (W Z) := ⟨rootEmb Z (Classical.arbitrary Z)⟩

/-! ### Properties of the marked tree -/

section Marked

variable [TotallySeparatedSpace Z]

theorem rigidSpace_W : RigidSpace (W Z) := ⟨(marking Z).eq_refl⟩

theorem finite_qclass (x : W Z) : (qclass x).Finite := by
  by_cases hin : ∃ ν, x ∈ (marking Z).M ν
  · obtain ⟨ν, hν⟩ := hin
    rw [(marking Z).qclass_eq_marker hν]
    cases ν with
    | nil => rw [(marking Z).M_nil]; exact finite_empty
    | cons k μ =>
      apply Set.finite_of_ncard_pos
      rw [(marking Z).ncard_M]
      have := (marking Z).two_le k μ
      omega
  · push Not at hin
    rw [(marking Z).qclass_eq_singleton hin]
    exact finite_singleton x

instance totallyDisconnectedSpace_W : TotallyDisconnectedSpace (W Z) := by
  refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
  by_contra hxy
  have hsub : S ⊆ qclass x := fun z hz U hU hxU ↦ hS.subset_isClopen hU ⟨x, hx, hxU⟩ hz
  have hfin : S.Finite := (finite_qclass Z x).subset hsub
  obtain ⟨z, -, hz1, hz2⟩ := isPreconnected_closed_iff.mp hS {x} (S \ {x}) isClosed_singleton
    (hfin.subset sdiff_subset).isClosed
    (fun z hz ↦ by
      by_cases h : z = x
      · exact Or.inl h
      · exact Or.inr ⟨hz, h⟩)
    ⟨x, hx, rfl⟩ ⟨y, hy, hy, fun h ↦ hxy h.symm⟩
  exact hz2.2 hz1

/-- Every nonempty clopen set of the tree is unbounded. -/
theorem exists_norm_gt {U : Set (W Z)} (hU : IsClopen U) (hne : U.Nonempty) (R : ℝ) :
    ∃ x ∈ U, R < ‖x.val‖ := by
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.mp hU.isOpen
  obtain ⟨y, hyU, j, μ, p, hp, hy⟩ :=
    ((marking Z).dense_nonroot).inter_open_nonempty U hU.isOpen hne
  have hpO : (data Z).vec (j :: μ) p ∈ O := by
    rw [← hOU] at hyU
    rw [← hy]
    exact hyU
  obtain ⟨_, hO', ⟨k, -, rfl⟩⟩ := _root_.mem_closure_iff.mp
    ((marking Z).dense_cons j μ p hp 0) _ (hO.preimage ((data Z).continuous_vec _)) hpO
  let e : CompleteErdosSpace → W Z := fun w ↦
    ⟨(data Z).vec (k :: j :: μ) ((0 : VZ), epart w.val),
      Data.vec_mem ⟨rfl, epart_mem w.property⟩⟩
  have he : Continuous e := (((data Z).continuous_vec _).comp
    ((continuous_const.prodMk (continuous_id.prodMk continuous_const)).comp
      continuous_subtypeVal)).subtype_mk _
  have h0 : (0 : CompleteErdosSpace) ∈ e ⁻¹' U := by
    rw [mem_preimage, ← hOU, mem_preimage]
    change (data Z).vec (k :: j :: μ) ((0 : VZ), epart 0) ∈ O
    rw [epart_zero, Prod.mk_zero_zero, Data.vec_cons_zero]
    exact hO'
  obtain ⟨w, hwU, hw⟩ := exists_norm_gt_of_isClopen_E (hU.preimage he) h0 R
  refine ⟨e w, hwU, hw.trans_le ?_⟩
  calc ‖w.val‖ = ‖((0 : VZ), epart w.val)‖ := by
        rw [Prod.norm_def, norm_zero, norm_epart, max_eq_right (norm_nonneg _)]
    _ = ‖(e w).val (k :: j :: μ)‖ := by
        change _ = ‖(data Z).vec _ _ _‖
        rw [Data.vec_apply_self]
    _ ≤ ‖(e w).val‖ := lp.norm_apply_le_norm one_ne_zero _ _

/-! ### A locally finite family of clopen sets -/

/-- The points whose coordinate at the child `[k]` of the root has first Erdős coordinate `1`. -/
def S (k : ℕ) : Set (W Z) := {x | (x.val [k]).2.1 0 = 1}

omit [TotallySeparatedSpace Z] in
theorem continuous_coordS (k : ℕ) : Continuous fun x : W Z ↦ (x.val [k]).2.1 0 :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 0).continuous.comp (continuous_fst.comp
    (continuous_snd.comp ((continuous_coord [k]).comp continuous_subtypeVal)))

omit [TotallySeparatedSpace Z] in
theorem isClopen_S (k : ℕ) : IsClopen (S Z k) := by
  refine ⟨isClosed_eq (continuous_coordS Z k) continuous_const, ?_⟩
  have : S Z k = (fun x : W Z ↦ (x.val [k]).2.1 0) ⁻¹' Ioi (3 / 4) := by
    ext x
    simp only [S, mem_ofPred_eq, mem_preimage, mem_Ioi]
    constructor
    · intro h; rw [h]; norm_num
    · exact eq_one_of_lt (fst_mem_Ec (x.property [k]).1.2 0)
  rw [this]
  exact isOpen_Ioi.preimage (continuous_coordS Z k)

omit [TotallySeparatedSpace Z] in
theorem one_le_norm_of_mem_S {k : ℕ} {x : W Z} (hx : x ∈ S Z k) : 1 ≤ ‖x.val [k]‖ := by
  have h1 : ‖(x.val [k]).2.1 0‖ ≤ ‖(x.val [k]).2.1‖ := lp.norm_apply_le_norm two_ne_zero _ _
  have h2 : ‖(x.val [k]).2.1‖ ≤ ‖(x.val [k]).2‖ := norm_fst_le _
  have h3 : ‖(x.val [k]).2‖ ≤ ‖x.val [k]‖ := norm_snd_le _
  have hx' : (x.val [k]).2.1 0 = 1 := hx
  rw [hx', norm_one] at h1
  linarith

omit [TotallySeparatedSpace Z] in
theorem locallyFinite_S : LocallyFinite (S Z) := by
  intro x
  have hsum : Summable fun k : ℕ ↦ ‖x.val [k]‖ :=
    (hasSum_norm_one x.val).summable.comp_injective fun a b h ↦ by simpa using h
  obtain ⟨K, hK⟩ := eventually_atTop.mp
    (hsum.tendsto_atTop_zero.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num)))
  refine ⟨ball x (1 / 2), ball_mem_nhds x (by norm_num), (finite_Iio K).subset ?_⟩
  rintro k ⟨y, hyS, hyx⟩
  by_contra hk
  have hk' := hK k (not_lt.mp hk)
  have h1 := one_le_norm_of_mem_S Z hyS
  have h2 : ‖y.val [k] - x.val [k]‖ < 1 / 2 := by
    calc ‖y.val [k] - x.val [k]‖ = ‖(y.val - x.val) [k]‖ := by
          rw [lp.coeFn_sub, Pi.sub_apply]
      _ ≤ ‖y.val - x.val‖ := lp.norm_apply_le_norm one_ne_zero _ _
      _ = dist y x := by rw [Subtype.dist_eq, dist_eq_norm]
      _ < 1 / 2 := hyx
  have := norm_sub_norm_le (y.val [k]) (x.val [k])
  linarith

/-- The union of the sets `S k` over `k ∈ A`. -/
def C (A : Set ℕ) : Set (W Z) := ⋃ k ∈ A, S Z k

omit [TotallySeparatedSpace Z] in
theorem isClopen_C (A : Set ℕ) : IsClopen (C Z A) := by
  refine ⟨?_, isOpen_biUnion fun k _ ↦ (isClopen_S Z k).isOpen⟩
  rw [C, biUnion_eq_iUnion]
  exact ((locallyFinite_S Z).comp_injective Subtype.val_injective).isClosed_iUnion
    fun k ↦ (isClopen_S Z k).isClosed

omit [TotallySeparatedSpace Z] in
theorem eq_of_mem_S {k k' : ℕ} {x : W Z} (hk : x ∈ S Z k) (hk' : x ∈ S Z k') : k = k' := by
  have hne : ∀ {i}, x ∈ S Z i → x.val [i] ≠ 0 := fun {i} hi h0 ↦ by
    have : (x.val [i]).2.1 0 = 1 := hi
    rw [h0] at this
    simp at this
  have h1 := (x.property []).2 k (hne hk)
  have h2 := (x.property []).2 k' (hne hk')
  exact (data Z).att_injective [] (h1.symm.trans h2)

/-- The Erdős point with first coordinate `1`. -/
def e1 : L2 := lp.single 2 0 1

theorem e1_mem : e1 ∈ Ec := by
  intro n
  by_cases hn : n = 0
  · subst hn
    rw [e1, lp.single_apply_self]
    exact Or.inr ⟨0, by simp⟩
  · rw [e1, lp.single_apply_ne _ _ _ hn]
    exact Or.inl rfl

/-- A point of `S k`. -/
def sk (k : ℕ) : W Z := (data Z).vecMap [k] ⟨((0 : VZ), epart e1), rfl, epart_mem e1_mem⟩

omit [TotallySeparatedSpace Z] in
theorem sk_mem (k : ℕ) : sk Z k ∈ S Z k := by
  change (((data Z).vec [k] ((0 : VZ), epart e1)) [k]).2.1 0 = 1
  rw [Data.vec_apply_self]
  change e1 0 = 1
  rw [e1, lp.single_apply_self]

omit [TotallySeparatedSpace Z] in
theorem sk_mem_C_iff (k : ℕ) (A : Set ℕ) : sk Z k ∈ C Z A ↔ k ∈ A := by
  constructor
  · intro h
    obtain ⟨i, hi, hiS⟩ := mem_iUnion₂.mp h
    rwa [eq_of_mem_S Z (sk_mem Z k) hiS]
  · intro h
    exact mem_iUnion₂.mpr ⟨k, h, sk_mem Z k⟩

/-! ### The doubled tree -/

theorem bool_comm : ∀ σ τ : Bool → Bool, Injective σ → Injective τ → ∀ b, σ (τ b) = τ (σ b) := by
  decide

/-- A homeomorphism of the doubled tree acts on each fibre by a permutation. -/
theorem exists_fibre (f : W Z × Bool ≃ₜ W Z × Bool) (x : W Z) :
    ∃ σ : Bool → Bool, Injective σ ∧ ∀ c, f (x, c) = (x, σ c) := by
  have hf : ∀ c, f (x, c) = (x, (f (x, c)).2) := fun c ↦
    Prod.ext ((marking Z).fst_eq_of_prod f x c) rfl
  refine ⟨fun c ↦ (f (x, c)).2, fun c c' h ↦ ?_, hf⟩
  have := f.injective ((hf c).trans ((congrArg (Prod.mk x) h).trans (hf c').symm))
  exact congrArg Prod.snd this

theorem abelianHomeomorphismGroup_W2 : AbelianHomeomorphismGroup (W Z × Bool) := by
  refine ⟨fun f g ↦ Homeomorph.ext fun p ↦ ?_⟩
  obtain ⟨x, b⟩ := p
  obtain ⟨σ, hσi, hσ⟩ := exists_fibre Z f x
  obtain ⟨τ, hτi, hτ⟩ := exists_fibre Z g x
  change g (f (x, b)) = f (g (x, b))
  rw [hσ, hτ, hτ, hσ]
  exact congrArg (Prod.mk x) (bool_comm _ _ hτi hσi b)

end Marked

/-! ### The space `H`: the tree with a point at infinity -/

/-- The tree with a point at infinity. -/
abbrev H : Type _ := NormInfinityExtension.Ext (Subtype.val : W Z → ℓ¹(List ℕ, V))

theorem isEmbedding_val : IsEmbedding (Subtype.val : W Z → ℓ¹(List ℕ, V)) :=
  IsEmbedding.subtypeVal

instance : IsCompletelyMetrizableSpace (H Z) :=
  (NormInfinityExtension.isGδ_extension
    (by rw [Subtype.range_coe]; exact isGδ_W Z)).isCompletelyMetrizableSpace

instance : SeparableSpace (H Z) :=
  (NormInfinityExtension.isSeparable_extension
    (by rw [Subtype.range_coe]; exact isSeparable_W Z)).separableSpace

instance : Nontrivial (H Z) := NormInfinityExtension.nontrivial

/-- The base as a closed subspace of `H`. -/
def baseH (z : Z) : H Z := NormInfinityExtension.incl _ (rootEmb Z z)

theorem isClosedEmbedding_baseH : IsClosedEmbedding (baseH Z) :=
  NormInfinityExtension.isClosedEmbedding_incl_comp (isEmbedding_val Z)
    (isClosedEmbedding_rootEmb Z) (C := 1) fun z ↦ (norm_rootEmb Z z).le

theorem dimAtMostOneSpace_of_H (h : DimAtMostOneSpace (H Z)) : DimAtMostOneSpace Z :=
  PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding (isClosedEmbedding_baseH Z)

theorem finiteDimensionalSpace_of_H (h : FiniteDimensionalSpace (H Z)) :
    FiniteDimensionalSpace Z :=
  PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_baseH Z)

theorem countableDimensionalSpace_of_H (h : CountableDimensionalSpace (H Z)) :
    CountableDimensionalSpace Z :=
  PolishSpaces.countableDimensionalSpace_of_isEmbedding (isClosedEmbedding_baseH Z).isEmbedding

theorem weaklyInfiniteDimensionalSpace_of_H (h : WeaklyInfiniteDimensionalSpace (H Z)) :
    WeaklyInfiniteDimensionalSpace Z :=
  PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_baseH Z)

section MarkedH

variable [TotallySeparatedSpace Z]

instance : HasDispersionPoint (H Z) :=
  NormInfinityExtension.hasDispersionPoint (isEmbedding_val Z) fun _ hU hne R ↦
    exists_norm_gt Z hU hne R

theorem map_point_H (h : H Z ≃ₜ H Z) :
    h (NormInfinityExtension.point _) = NormInfinityExtension.point _ :=
  fixes_dispersion_point
    (NormInfinityExtension.isTotallyDisconnected_compl_point (isEmbedding_val Z)) h

theorem rigidSpace_H : RigidSpace (H Z) :=
  NormInfinityExtension.rigidSpace (isEmbedding_val Z) (map_point_H Z) (rigidSpace_W Z)

instance : Subsingleton (H Z ≃ₜ H Z) :=
  ⟨fun a b ↦ ((rigidSpace_H Z).out a).trans ((rigidSpace_H Z).out b).symm⟩

theorem finiteHomeomorphismGroup_H : FiniteHomeomorphismGroup (H Z) := ⟨Finite.of_subsingleton⟩

theorem countableHomeomorphismGroup_H : CountableHomeomorphismGroup (H Z) :=
  ⟨Finite.to_countable⟩

theorem abelianHomeomorphismGroup_H : AbelianHomeomorphismGroup (H Z) :=
  ⟨fun _ _ ↦ Subsingleton.elim _ _⟩

theorem homeomorphismFixedPointProperty_H : HomeomorphismFixedPointProperty (H Z) :=
  NormInfinityExtension.homeomorphismFixedPointProperty (map_point_H Z)

theorem not_homogeneousSpace_H : ¬HomogeneousSpace (H Z) :=
  NormInfinityExtension.not_homogeneousSpace (map_point_H Z)

theorem not_countableDenseHomogeneousSpace_H : ¬CountableDenseHomogeneousSpace (H Z) :=
  NormInfinityExtension.not_countableDenseHomogeneousSpace (map_point_H Z)

end MarkedH

/-! ### The space `H₂`: two copies of the tree with a common point at infinity -/

/-- The heights of the two sheets. -/
def bv (b : Bool) : ℝ := if b then 1 else 0

theorem isEmbedding_bv : IsEmbedding bv := by
  refine (IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_of_discreteTopology
    ?_ fun s _ ↦ (s.toFinite.image bv).isClosed).isEmbedding
  intro a b h
  cases a <;> cases b <;> first | rfl | (norm_num [bv] at h)

theorem norm_bv_le (b : Bool) : ‖bv b‖ ≤ 1 := by
  cases b <;> simp [bv]

/-- The embedding of the doubled tree. -/
def j2 : W Z × Bool → ℓ¹(List ℕ, V) × ℝ := Prod.map Subtype.val bv

/-- Two copies of the tree with a common point at infinity. -/
abbrev H2 : Type _ := NormInfinityExtension.Ext (j2 Z)

theorem isEmbedding_j2 : IsEmbedding (j2 Z) := (isEmbedding_val Z).prodMap isEmbedding_bv

instance : IsCompletelyMetrizableSpace (H2 Z) := by
  refine (NormInfinityExtension.isGδ_extension ?_).isCompletelyMetrizableSpace
  rw [j2, range_prodMap, Subtype.range_coe, Set.prod_eq]
  exact ((isGδ_W Z).preimage continuous_fst).inter
    ((finite_range bv).isClosed.isGδ.preimage continuous_snd)

instance : SeparableSpace (H2 Z) :=
  (NormInfinityExtension.isSeparable_extension
    (isSeparable_range (isEmbedding_j2 Z).continuous)).separableSpace

instance : Nontrivial (H2 Z) := NormInfinityExtension.nontrivial

theorem norm_j2_le (x : W Z) (b c : Bool) : ‖j2 Z (x, b)‖ ≤ ‖j2 Z (x, c)‖ + 1 := by
  change ‖(x.val, bv b)‖ ≤ ‖(x.val, bv c)‖ + 1
  rw [Prod.norm_def, Prod.norm_def]
  refine max_le ?_ ?_
  · linarith [le_max_left ‖x.val‖ ‖bv c‖]
  · linarith [le_max_right ‖x.val‖ ‖bv c‖, norm_nonneg (bv c), norm_bv_le b]

/-- The base as a closed subspace of `H₂`. -/
def baseH2 (z : Z) : H2 Z := NormInfinityExtension.incl _ (rootEmb Z z, false)

theorem isClosedEmbedding_baseH2 : IsClosedEmbedding (baseH2 Z) := by
  have hl : IsClosedEmbedding fun w : W Z ↦ (w, false) := by
    refine ⟨isEmbedding_prodMkLeft false, ?_⟩
    have : range (fun w : W Z ↦ (w, false)) = {p | p.2 = false} := by
      ext ⟨w, b⟩
      constructor
      · rintro ⟨w', h⟩
        exact (congrArg Prod.snd h).symm
      · intro hb
        exact ⟨w, Prod.ext rfl hb.symm⟩
    rw [this]
    exact isClosed_eq continuous_snd continuous_const
  refine NormInfinityExtension.isClosedEmbedding_incl_comp (isEmbedding_j2 Z)
    (hl.comp (isClosedEmbedding_rootEmb Z)) (C := 1) fun z ↦ ?_
  change ‖((rootEmb Z z).val, bv false)‖ ≤ 1
  rw [Prod.norm_def]
  exact max_le (norm_rootEmb Z z).le (norm_bv_le false)

theorem dimAtMostOneSpace_of_H2 (h : DimAtMostOneSpace (H2 Z)) : DimAtMostOneSpace Z :=
  PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding (isClosedEmbedding_baseH2 Z)

theorem finiteDimensionalSpace_of_H2 (h : FiniteDimensionalSpace (H2 Z)) :
    FiniteDimensionalSpace Z :=
  PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_baseH2 Z)

theorem countableDimensionalSpace_of_H2 (h : CountableDimensionalSpace (H2 Z)) :
    CountableDimensionalSpace Z :=
  PolishSpaces.countableDimensionalSpace_of_isEmbedding (isClosedEmbedding_baseH2 Z).isEmbedding

theorem weaklyInfiniteDimensionalSpace_of_H2 (h : WeaklyInfiniteDimensionalSpace (H2 Z)) :
    WeaklyInfiniteDimensionalSpace Z :=
  PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_baseH2 Z)

/-- Swap the two sheets over the clopen set `C A`. -/
def swapFun (A : Set ℕ) (p : W Z × Bool) : W Z × Bool :=
  (p.1, xor p.2 ((C Z A).boolIndicator p.1))

theorem swapFun_swapFun (A : Set ℕ) (p : W Z × Bool) : swapFun Z A (swapFun Z A p) = p := by
  obtain ⟨x, b⟩ := p
  simp only [swapFun]
  congr 1
  generalize (C Z A).boolIndicator x = c
  cases b <;> cases c <;> rfl

theorem continuous_swapFun (A : Set ℕ) : Continuous (swapFun Z A) :=
  continuous_fst.prodMk
    ((continuous_of_discreteTopology (f := fun q : Bool × Bool ↦ xor q.1 q.2)).comp
    (continuous_snd.prodMk
      (((continuous_boolIndicator_iff_isClopen _).mpr (isClopen_C Z A)).comp continuous_fst)))

/-- The sheet swap over `C A`. -/
def swap (A : Set ℕ) : W Z × Bool ≃ₜ W Z × Bool where
  toFun := swapFun Z A
  invFun := swapFun Z A
  left_inv := swapFun_swapFun Z A
  right_inv := swapFun_swapFun Z A
  continuous_toFun := continuous_swapFun Z A
  continuous_invFun := continuous_swapFun Z A

/-- The homeomorphism of `H₂` swapping the sheets over `C A`. -/
def swapH2 (A : Set ℕ) : H2 Z ≃ₜ H2 Z :=
  NormInfinityExtension.extend (isEmbedding_j2 Z) (swap Z A) (fun y ↦ norm_j2_le Z y.1 y.2 _)
    (fun y ↦ norm_j2_le Z y.1 y.2 _)

theorem swapH2_injective : Injective (swapH2 Z) := by
  intro A B h
  ext k
  have hA := NormInfinityExtension.extend_incl (isEmbedding_j2 Z) (swap Z A)
    (fun y ↦ norm_j2_le Z y.1 y.2 _) (fun y ↦ norm_j2_le Z y.1 y.2 _) (sk Z k, false)
  have hB := NormInfinityExtension.extend_incl (isEmbedding_j2 Z) (swap Z B)
    (fun y ↦ norm_j2_le Z y.1 y.2 _) (fun y ↦ norm_j2_le Z y.1 y.2 _) (sk Z k, false)
  have h1 := hA.symm.trans ((congrArg
    (fun G : H2 Z ≃ₜ H2 Z ↦ G (NormInfinityExtension.incl (j2 Z) (sk Z k, false))) h).trans hB)
  have h2 := congrArg Prod.snd
    (NormInfinityExtension.incl_injective (isEmbedding_j2 Z).injective h1)
  change xor false ((C Z A).boolIndicator (sk Z k)) =
    xor false ((C Z B).boolIndicator (sk Z k)) at h2
  rw [Bool.false_xor, Bool.false_xor] at h2
  rw [← sk_mem_C_iff Z k A, ← sk_mem_C_iff Z k B, mem_iff_boolIndicator, mem_iff_boolIndicator,
    h2]

theorem not_countableHomeomorphismGroup_H2 : ¬CountableHomeomorphismGroup (H2 Z) := by
  rintro ⟨h⟩
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat (H2 Z ≃ₜ H2 Z)
  exact cantor_injective _ (hf.comp (swapH2_injective Z))

theorem not_finiteHomeomorphismGroup_H2 : ¬FiniteHomeomorphismGroup (H2 Z) := fun hf ↦
  not_countableHomeomorphismGroup_H2 Z ⟨@Finite.to_countable _ hf.out⟩

theorem not_rigidSpace_H2 : ¬RigidSpace (H2 Z) := fun h ↦
  empty_ne_univ (swapH2_injective Z ((h.out _).trans (h.out _).symm))

section MarkedH2

variable [TotallySeparatedSpace Z]

theorem exists_norm_gt2 {U : Set (W Z × Bool)} (hU : IsClopen U) (hne : U.Nonempty) (R : ℝ) :
    ∃ y ∈ U, R < ‖j2 Z y‖ := by
  obtain ⟨⟨x, b⟩, hxb⟩ := hne
  obtain ⟨w, hw, hR⟩ := exists_norm_gt Z (U := (fun w ↦ (w, b)) ⁻¹' U)
    (hU.preimage (continuous_id.prodMk continuous_const)) ⟨x, hxb⟩ R
  exact ⟨(w, b), hw, hR.trans_le (norm_fst_le (j2 Z (w, b)))⟩

instance : HasDispersionPoint (H2 Z) :=
  NormInfinityExtension.hasDispersionPoint (isEmbedding_j2 Z) fun _ hU hne R ↦
    exists_norm_gt2 Z hU hne R

theorem map_point_H2 (h : H2 Z ≃ₜ H2 Z) :
    h (NormInfinityExtension.point _) = NormInfinityExtension.point _ :=
  fixes_dispersion_point
    (NormInfinityExtension.isTotallyDisconnected_compl_point (isEmbedding_j2 Z)) h

theorem abelianHomeomorphismGroup_H2 : AbelianHomeomorphismGroup (H2 Z) :=
  NormInfinityExtension.abelianHomeomorphismGroup (isEmbedding_j2 Z) (map_point_H2 Z)
    (abelianHomeomorphismGroup_W2 Z)

theorem homeomorphismFixedPointProperty_H2 : HomeomorphismFixedPointProperty (H2 Z) :=
  NormInfinityExtension.homeomorphismFixedPointProperty (map_point_H2 Z)

theorem not_homogeneousSpace_H2 : ¬HomogeneousSpace (H2 Z) :=
  NormInfinityExtension.not_homogeneousSpace (map_point_H2 Z)

theorem not_countableDenseHomogeneousSpace_H2 : ¬CountableDenseHomogeneousSpace (H2 Z) :=
  NormInfinityExtension.not_countableDenseHomogeneousSpace (map_point_H2 Z)

end MarkedH2

/-! ### The fixed-point property -/

/-- The copy of complete Erdős space through the root of the piece of the node `k :: j :: μ`,
for `ν = (k, j, μ)`. -/
def erdosBranch (ν : ℕ × ℕ × List ℕ) (w : CompleteErdosSpace) : W Z :=
  ⟨(data Z).vec (ν.1 :: ν.2.1 :: ν.2.2) ((0 : VZ), epart w.val),
    Data.vec_mem ⟨rfl, epart_mem w.property⟩⟩

theorem continuous_erdosBranch (ν : ℕ × ℕ × List ℕ) : Continuous (erdosBranch Z ν) :=
  (((data Z).continuous_vec _).comp
    ((continuous_const.prodMk (continuous_id.prodMk continuous_const)).comp
      continuous_subtypeVal)).subtype_mk _

theorem norm_le_norm_erdosBranch (ν : ℕ × ℕ × List ℕ) (w : CompleteErdosSpace) :
    ‖w.val‖ ≤ ‖(erdosBranch Z ν w).val‖ :=
  calc ‖w.val‖ = ‖((0 : VZ), epart w.val)‖ := by
        rw [Prod.norm_def, norm_zero, norm_epart, max_eq_right (norm_nonneg _)]
    _ = ‖(erdosBranch Z ν w).val (ν.1 :: ν.2.1 :: ν.2.2)‖ := by
        change _ = ‖(data Z).vec _ _ _‖
        rw [Data.vec_apply_self]
    _ ≤ ‖(erdosBranch Z ν w).val‖ := lp.norm_apply_le_norm one_ne_zero _ _

section MarkedFixedPoint

variable [TotallySeparatedSpace Z]

/-- The copies of complete Erdős space through the roots of the pieces of depth at least two
are together dense in the tree. -/
theorem dense_erdosBranch : Dense (⋃ ν, range (erdosBranch Z ν)) := by
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.mp hU
  obtain ⟨y, hyU, j, μ, p, hp, hy⟩ :=
    ((marking Z).dense_nonroot).inter_open_nonempty U hU hne
  have hpO : (data Z).vec (j :: μ) p ∈ O := by
    rw [← hOU] at hyU
    rw [← hy]
    exact hyU
  obtain ⟨_, hO', ⟨k, -, rfl⟩⟩ := _root_.mem_closure_iff.mp
    ((marking Z).dense_cons j μ p hp 0) _ (hO.preimage ((data Z).continuous_vec _)) hpO
  refine ⟨erdosBranch Z (k, j, μ) 0, ?_, mem_iUnion.mpr ⟨(k, j, μ), 0, rfl⟩⟩
  rw [← hOU, mem_preimage]
  change (data Z).vec (k :: j :: μ) ((0 : VZ), epart 0) ∈ O
  rw [epart_zero, Prod.mk_zero_zero, Data.vec_cons_zero]
  exact hO'

/-- The marked railway tree with a point at infinity has the fixed-point property: a continuous
self-map moving infinity is constant on each copy of the complete Erdős dispersion space through
infinity, and these copies are dense. -/
theorem fixedPointProperty_H : FixedPointProperty (H Z) := by
  refine CompleteErdosInfinity.fixedPointProperty_of_dense_maps
    (NormInfinityExtension.isTotallyDisconnected_compl_point (isEmbedding_val Z))
    (fun ν ↦ NormInfinityExtension.incl _ ∘ erdosBranch Z ν)
    (fun ν ↦ (NormInfinityExtension.continuous_incl continuous_subtypeVal).comp
      (continuous_erdosBranch Z ν))
    (fun ν w ↦ NormInfinityExtension.dist_incl_point_le _ (norm_nonneg _)
      (norm_le_norm_erdosBranch Z ν w)) ?_
  have h := NormInfinityExtension.dense_insert_point_image continuous_subtypeVal
    (dense_erdosBranch Z)
  rwa [image_iUnion, ← iUnion_congr fun ν ↦ range_comp _ _] at h

/-- The copies of complete Erdős space through the roots of the pieces of depth at least two, on
both sheets, are together dense in the doubled tree. -/
theorem dense_erdosBranch2 :
    Dense (⋃ ν : (ℕ × ℕ × List ℕ) × Bool, range fun w ↦ (erdosBranch Z ν.1 w, ν.2)) := by
  refine ((dense_erdosBranch Z).prod dense_univ).mono ?_
  rintro ⟨x, b⟩ ⟨hx, -⟩
  obtain ⟨ν, w, rfl⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨(ν, b), w, rfl⟩

omit [TotallySeparatedSpace Z] in
theorem continuous_incl_erdosBranch2 (ν : (ℕ × ℕ × List ℕ) × Bool) :
    Continuous fun w ↦ NormInfinityExtension.incl (j2 Z) (erdosBranch Z ν.1 w, ν.2) :=
  (NormInfinityExtension.continuous_incl (isEmbedding_j2 Z).continuous).comp
    ((continuous_erdosBranch Z ν.1).prodMk continuous_const)

omit [TotallySeparatedSpace Z] in
theorem dist_incl_erdosBranch2_le (ν : (ℕ × ℕ × List ℕ) × Bool) (w : CompleteErdosSpace) :
    dist (NormInfinityExtension.incl (j2 Z) (erdosBranch Z ν.1 w, ν.2))
      (NormInfinityExtension.point (j2 Z)) ≤ (1 + ‖w.val‖)⁻¹ :=
  NormInfinityExtension.dist_incl_point_le _ (norm_nonneg _)
    ((norm_le_norm_erdosBranch Z ν.1 w).trans (norm_fst_le (j2 Z (erdosBranch Z ν.1 w, ν.2))))

/-- Two copies of the marked railway tree with a common point at infinity have the fixed-point
property. -/
theorem fixedPointProperty_H2 : FixedPointProperty (H2 Z) := by
  have h := NormInfinityExtension.dense_insert_point_image (isEmbedding_j2 Z).continuous
    (dense_erdosBranch2 Z)
  rw [image_iUnion, ← iUnion_congr fun ν ↦ range_comp _ _] at h
  exact CompleteErdosInfinity.fixedPointProperty_of_dense_maps (X := H2 Z)
    (NormInfinityExtension.isTotallyDisconnected_compl_point (isEmbedding_j2 Z))
    (fun (ν : (ℕ × ℕ × List ℕ) × Bool) w ↦
      NormInfinityExtension.incl (j2 Z) (erdosBranch Z ν.1 w, ν.2))
    (continuous_incl_erdosBranch2 Z) (dist_incl_erdosBranch2_le Z) h

end MarkedFixedPoint

end TopologyByExample.MarkerSpace
