/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalDispersion.Retained
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Tactic.Positivity

/-!
# Finding a single wall carrying all nearby vertical separations

On the unmarked columns the retained heights are dense. A separation
therefore has genuine vertical transition points wherever both colours
appear. Requiring membership in both vertical closures gives a Gδ
condition, so Baire's theorem concentrates these points locally on one wall.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.RationalDispersion

/-- Restrict a subset of the product to a single vertical. -/
def fibre (A : Set (C × ℝ)) (x : C) := (fun r ↦ (x, r)) ⁻¹' A

theorem open_fibre {A : Set (C × ℝ)} (ho : IsOpen A) (x : C) : IsOpen (fibre A x) :=
  ho.preimage (continuous_const.prodMk continuous_id)

theorem open_level {A : Set (C × ℝ)} (ho : IsOpen A) (r : ℝ) :
    IsOpen {x : C | (x, r) ∈ A} :=
  ho.preimage (continuous_id.prodMk continuous_const)

private theorem gdelta_fibre {A : Set (C × ℝ)} (ho : IsOpen A) :
    IsGδ {p : C × ℝ | p.2 ∈ closure (fibre A p.1 ∩ Ici 0)} := by
  let S (n : ℕ) := {p : C × ℝ | ∃ r, ((p.1, r) ∈ A ∧ 0 ≤ r) ∧ dist p.2 r < 1 / (n + 1 : ℝ)}
  have he : {p : C × ℝ | p.2 ∈ closure (fibre A p.1 ∩ Ici 0)} = ⋂ n, S n := by
    ext p
    rw [mem_ofPred, Metric.mem_closure_iff, mem_iInter]
    refine ⟨fun h n ↦ h _ (by positivity), ?_⟩
    intro h ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨r, hr, hd⟩ := h n
    exact ⟨r, hr, hd.trans hn⟩
  rw [he]
  refine IsGδ.iInter fun n ↦ IsOpen.isGδ (isOpen_iff_mem_nhds.mpr ?_)
  rintro p ⟨r, ⟨hr, hr'⟩, hd⟩
  have hm := ((open_level ho r).preimage continuous_fst).inter
    (isOpen_lt (continuous_snd.dist (continuous_const (y := r)))
      (continuous_const (y := (1 / (n + 1 : ℝ)))))
  exact mem_of_superset (hm.mem_nhds (show p ∈ _ from ⟨hr, hd⟩))
    fun q hq ↦ ⟨r, ⟨hq.1, hr'⟩, hq.2⟩

/-- An open pair separating the chosen part of the product, possibly
trivially. -/
structure Split (P : Pattern) (A B : Set (C × ℝ)) : Prop where
  /-- The first side is open. -/
  left : IsOpen A
  /-- The second side is open. -/
  right : IsOpen B
  /-- Every retained point belongs to one side. -/
  covers : P.strand ⊆ A ∪ B
  /-- No retained point belongs to both. -/
  disjoint : ∀ p ∈ P.strand, p ∈ A → p ∉ B

namespace Pattern

/-- Points of transition on a single generic vertical. -/
def transition (P : Pattern) (A B : Set (C × ℝ)) : Set (C × ℝ) :=
  {p | p.1 ∈ P.good ∧ 0 < p.2 ∧
    p.2 ∈ closure (fibre A p.1 ∩ Ici 0) ∧ p.2 ∈ closure (fibre B p.1 ∩ Ici 0)}

end Pattern

namespace Split

variable {P : Pattern} {A B : Set (C × ℝ)} (h : Split P A B)
include h

theorem swap : Split P B A :=
  ⟨h.right, h.left, by rw [union_comm]; exact h.covers, fun p hp hb ha ↦ h.disjoint p hp ha hb⟩

private theorem unmarked_disjoint {x : C} (hx : x ∈ P.good) {r : ℝ}
    (ha : r ∈ closure (fibre A x ∩ Ici 0)) (hb : (x, r) ∈ B) : False := by
  have he := (open_fibre h.right x).mem_nhds (show r ∈ fibre B x from hb)
  obtain ⟨z, hz, ha', hz'⟩ := mem_closure_iff_nhds.mp ha _ he
  rcases (show 0 ≤ z from hz').eq_or_lt with he' | hp
  · subst z
    exact h.disjoint _ (P.bottom x) ha' hz
  obtain ⟨t, ⟨ht, ht'⟩, hs⟩ := P.dense_strand hx
    ((open_fibre h.right x).inter (open_fibre h.left x)) ⟨hz, ha'⟩ hp
  exact h.disjoint _ hs ht' ht


theorem vertical {x : C} (hx : x ∈ P.good) {a b : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ha' : (x, a) ∈ A) (hb' : (x, b) ∈ B) :
    ∃ r ∈ uIcc a b, (x, r) ∈ P.transition A B := by
  let F := fibre A x ∩ Ici 0
  let G := fibre B x ∩ Ici 0
  have hpos : uIcc a b ⊆ Ici 0 := ordConnected_Ici.uIcc_subset ha hb
  have hc : uIcc a b ⊆ closure F ∪ closure G := by
    rw [← closure_union]
    intro r hr
    rcases (show 0 ≤ r from hpos hr).eq_or_lt with he | hp
    · subst r
      apply subset_closure
      rcases h.covers (P.bottom x) with h' | h'
      · exact Or.inl ⟨h', le_rfl⟩
      exact Or.inr ⟨h', le_rfl⟩
    refine mem_closure_iff.mpr fun O ho hO ↦ ?_
    obtain ⟨t, ht, ht'⟩ := P.dense_strand hx ho hO hp
    refine ⟨t, ht, ?_⟩
    rcases h.covers ht' with h' | h'
    · exact Or.inl ⟨h', ht'.1⟩
    exact Or.inr ⟨h', ht'.1⟩
  obtain ⟨r, hr, ha₁, hb₁⟩ := isPreconnected_closed_iff.mp isPreconnected_uIcc
    _ _ isClosed_closure isClosed_closure hc
    ⟨a, left_mem_uIcc, subset_closure ⟨ha', ha⟩⟩
    ⟨b, right_mem_uIcc, subset_closure ⟨hb', hb⟩⟩
  refine ⟨r, hr, hx, ?_, ha₁, hb₁⟩
  rcases (show 0 ≤ r from hpos hr).eq_or_lt with he | hp
  · subst r
    rcases h.covers (P.bottom x) with h' | h'
    · exact (h.swap.unmarked_disjoint hx hb₁ h').elim
    exact (h.unmarked_disjoint hx ha₁ h').elim
  exact hp

theorem concentrated (hn : (P.transition A B).Nonempty) :
    ∃ (i : ℕ) (x : C) (r : ℝ) (V : Set C) (l s : ℝ),
      (x, r) ∈ P.transition A B ∧ IsOpen V ∧ x ∈ V ∧ 0 < l ∧ r ∈ Ioo l s ∧
        ∀ y ∈ V, ∀ z ∈ Ioo l s, (y, z) ∈ P.transition A B → (y, z) ∈ P.wall i := by
  let H := P.transition A B
  have hg : IsGδ H := (P.good_Gdelta.preimage continuous_fst).inter
    ((isOpen_Ioi.isGδ.preimage continuous_snd).inter
      ((gdelta_fibre h.left).inter (gdelta_fibre h.right)))
  have : IsCompletelyMetrizableSpace H := hg.isCompletelyMetrizableSpace
  have : Nonempty H := hn.to_subtype
  let F := fun i ↦ (Subtype.val : H → _) ⁻¹' P.wall i
  have he : ⋃ i, F i = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_contra hm
    have hs : p.val ∈ P.strand := ⟨p.property.2.1.le, fun i h' ↦
      (hm (mem_iUnion.mpr ⟨i, h'⟩)).elim⟩
    rcases h.covers hs with h' | h'
    · exact h.swap.unmarked_disjoint p.property.1 p.property.2.2.2 h'
    exact h.unmarked_disjoint p.property.1 p.property.2.2.1 h'
  obtain ⟨i, p, hp⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (P.wall_closed i).preimage continuous_subtypeVal) he
  obtain ⟨T, ht, he'⟩ := isOpen_induced_iff.mp (isOpen_interior (s := F i))
  have hpt : p.val ∈ T := show p ∈ (Subtype.val : H → _) ⁻¹' T from he'.symm ▸ hp
  obtain ⟨V, W, hv, hw, hx, hr, hs⟩ := isOpen_prod_iff.mp ht _ _ hpt
  obtain ⟨l, s, hr', hls⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hw.mem_nhds hr)
  obtain ⟨b, hb, hb'⟩ := exists_between (max_lt p.property.2.1 hr'.1)
  refine ⟨i, p.val.1, p.val.2, V, b, s, p.property, hv, hx,
    (le_max_left _ _).trans_lt hb, ⟨hb', hr'.2⟩, ?_⟩
  intro y hy z hz hz'
  have hm : (⟨(y, z), hz'⟩ : H) ∈ (Subtype.val : H → _) ⁻¹' T :=
    hs ⟨hy, hls ⟨((le_max_right _ _).trans_lt hb).trans hz.1, hz.2⟩⟩
  rw [he'] at hm
  exact show (⟨(y, z), hz'⟩ : H) ∈ F i from interior_subset hm


private theorem conflict {i j : ℕ} {V : Set C} {l s : ℝ} (hv : IsOpen V)
    (hd : P.loc (i, j) ∈ V) (hl : 0 < l)
    (hc : ∀ y ∈ V, ∀ z ∈ Ioo l s, (y, z) ∈ P.transition A B → (y, z) ∈ P.wall i)
    (hm : P.mid i j ∈ Ioo l s) (ha : (P.loc (i, j), P.mid i j) ∈ A)
    {b : ℝ} (hb : b ∈ Ioo l s) (hb' : (P.loc (i, j), b) ∈ B) : False := by
  obtain ⟨_, _, _, _, _, hlo, hhi⟩ := P.oscillation i j
  let W := V ∩ {x | (x, P.mid i j) ∈ A} ∩ {x | (x, b) ∈ B}
  have hw : IsOpen W := (hv.inter (open_level h.left _)).inter (open_level h.right _)
  have hd' : P.loc (i, j) ∈ W := ⟨⟨hd, ha⟩, hb'⟩
  have hf (x : C) (hx : x ∈ W) (hg : x ∈ P.good) :
      ∃ z ∈ uIcc (P.mid i j) b, (x, z) ∈ P.wall i := by
    obtain ⟨z, hz, hz'⟩ := h.vertical hg (P.mid_pos _ _).le (hl.trans hb.1).le hx.1.2 hx.2
    exact ⟨z, hz, hc _ hx.1.1 z (ordConnected_Ioo.uIcc_subset hm hb hz) hz'⟩
  rcases le_total (P.mid i j) b with hle | hle
  · obtain ⟨x, hx, hg, hx'⟩ := hlo _ hw hd'
    obtain ⟨z, hz, hz'⟩ := hf _ hx hg
    rw [uIcc_of_le hle] at hz
    exact hz' (Or.inr (P.above_up hx' hz.1))
  obtain ⟨x, hx, hg, hx'⟩ := hhi _ hw hd'
  obtain ⟨z, hz, hz'⟩ := hf _ hx hg
  rw [uIcc_of_ge hle] at hz
  exact hz' (Or.inl (P.below_down hx' hz.2))

theorem no_transition (hn : (P.transition A B).Nonempty) : False := by
  obtain ⟨i, x, r, V, l, s, hr, hv, hx, hl, his, hc⟩ := h.concentrated hn
  obtain ⟨a, ha, ha', _⟩ := mem_closure_iff_nhds.mp hr.2.2.1 _ (isOpen_Ioo.mem_nhds his)
  obtain ⟨b, hb, hb', _⟩ := mem_closure_iff_nhds.mp hr.2.2.2 _ (isOpen_Ioo.mem_nhds his)
  let D := {y : C | ∀ t, P.Allows i y t → P.height i t ∈ Ioo l s}
  have ho : IsOpen D := P.all_open i continuous_id
    (O := {q : C × C | P.height i q.2 ∈ Ioo l s})
    (isOpen_Ioo.preimage ((P.cont i).comp continuous_snd))
  have hd : x ∈ D := by
    intro t ht
    rw [← P.generic_eq hr.1 ht (hc _ hx _ his hr)]
    exact his
  obtain ⟨j, ⟨⟨hj, hd'⟩, hja⟩, hjb⟩ := P.dense i _
    (((hv.inter ho).inter (open_level h.left a)).inter (open_level h.right b))
    ⟨x, ⟨⟨hx, hd⟩, ha'⟩, hb'⟩
  obtain ⟨t, u, ht, hu, ht', hu'⟩ := P.straddles i j
  have hm : P.mid i j ∈ Ioo l s := ⟨(hd' t ht).1.trans ht', hu'.trans (hd' u hu).2⟩
  rcases h.covers (P.retained i j) with ha₀ | hb₀
  · exact h.conflict hv hj hl hc hm ha₀ hb hjb
  refine h.swap.conflict hv hj hl ?_ hm hb₀ ha hja
  exact fun y hy z hz h' ↦ hc y hy z hz ⟨h'.1, h'.2.1, h'.2.2.2, h'.2.2.1⟩

theorem bottom_side (ha : ∀ x, (x, 0) ∈ A) : Disjoint P.strand B := by
  refine disjoint_left.mpr ?_
  rintro ⟨x, r⟩ hp hb
  obtain ⟨y, hy, hg⟩ := P.good_near (open_level h.right r) ⟨x, hb⟩
  obtain ⟨z, _, hz⟩ := h.vertical hg le_rfl hp.1 (ha y) hy
  exact h.no_transition ⟨(y, z), hz⟩

end Split

end TopologyByExample.RationalDispersion
