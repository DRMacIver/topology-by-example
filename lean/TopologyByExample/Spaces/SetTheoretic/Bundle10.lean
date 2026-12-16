/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
import all TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle12
import all TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.SetTheoretic.Bundle09
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle12

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle10`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.HeLimits
section _Consolidated_001

/-!
# Limits of families of parameter points


This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology

namespace TopologyByExample.HeDcpo

open He


namespace Param

variable {s : ℚ} {α : Type} (f : Ultrafilter α)

/-- An ultrafilter picks out a unique value at every coordinate. -/
theorem array_choice (g : α → Data) : ∃ h : Data, ∀ i, ∀ᶠ r in (f : Filter α), g r i = h i := by
  have he (i : Coord) : ∃ S, ∀ᶠ r in (f : Filter α), g r i = S :=
    Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_,rfl⟩)
  exact ⟨fun i ↦ (he i).choose,fun i ↦ (he i).choose_spec⟩

variable (v : α → Param s)

/-- Limits may be taken coordinatewise on arrays and on upper sets. -/
theorem exists_lim : ∃ w : Param s, (∀ i, ∀ᶠ r in (f : Filter α), (v r).g i = w.g i) ∧
    ∀ y, y ∈ w.E ↔ ∀ᶠ r in (f : Filter α), y ∈ (v r).E := by
  obtain ⟨g,hg⟩ := array_choice f (fun r ↦ (v r).g)
  refine ⟨⟨g,{y | ∀ᶠ r in (f : Filter α), y ∈ (v r).E},?_,?_,?_,?_⟩,hg,fun _ ↦ Iff.rfl⟩
  · intro i
    obtain ⟨r,hr⟩ := (hg i).exists
    rw [← hr]
    exact (v r).ok i
  · intro x y hxy hx
    exact Eventually.mono hx fun r hr ↦ (v r).good.upper hxy hr
  · intro y hy
    obtain ⟨r,hr⟩ := Eventually.exists hy
    exact (v r).good.height y hr
  · intro y hy i hi
    obtain ⟨r,hr,hr'⟩ := (Eventually.and hy (hg i)).exists
    rw [← hr']
    exact (v r).good.fits y hr i hi

/-- The parameter obtained by taking coordinatewise limits. -/
def lim := (exists_lim f v).choose

theorem lim_g (i) : ∀ᶠ r in (f : Filter α), (v r).g i = (lim f v).g i :=
  (exists_lim f v).choose_spec.1 i

theorem lim_E (y) : y ∈ (lim f v).E ↔ ∀ᶠ r in (f : Filter α), y ∈ (v r).E :=
  (exists_lim f v).choose_spec.2 y

theorem lim_agree (y) : ∀ᶠ r in (f : Filter α), (y ∈ (v r).E ↔ y ∈ (lim f v).E) := by
  by_cases h : y ∈ (lim f v).E
  · exact ((lim_E f v _).mp h).mono fun _ hr ↦ iff_of_true hr h
  · exact (Ultrafilter.eventually_not.mpr (mt (lim_E f v _).mpr h)).mono fun _ hr ↦
      iff_of_false hr h

theorem avoid (y) (hy : ¬(lim f v).x ≤ y) : ∀ᶠ r in (f : Filter α), ¬(v r).x ≤ y := by
  apply Ultrafilter.eventually_not.mpr
  intro he
  simp only [fun q : Param s ↦ q.label.cone, Ultrafilter.eventually_or] at he
  rcases he with h|h
  · obtain ⟨q,rfl⟩ := h.exists
    have hh := h.mono fun _ hr ↦ x_injective hr
    have hq : lim f v = v q := by
      apply Param.ext
      · funext i
        obtain ⟨r,hr,h'⟩ := ((lim_g f v i).and hh).exists
        rw [← hr,h']
      · ext w
        obtain ⟨r,hr,h'⟩ := ((lim_agree f v w).and hh).exists
        rw [← hr,h']
    exact hy (congrArg x hq).le
  exact hy (((lim f v).label.cone y).mpr (Or.inr ((lim_E f v _).mpr h)))


/-- Information contributing to the marker bounds at coordinate i. -/
def mask (q : Param s) (i : Coord) : Finset (Letter i.2.2) :=
  if s = i.1 then Γ q.rank i.2.1 i.2.2 else q.g i

theorem mask_bound (q : Param s) (i) : (q.mask i).card ≤ width (p s) (weight i) := by
  unfold mask
  split
  · exact (marker_le _ i).trans (by have := margin s i; omega)
  exact q.ok i

theorem mask_cone (q : Param s) (i : Coord) (w) (hw : q.x ≤ w) (he : w.ht = i.1) :
    Γ w.rk i.2.1 i.2.2 ⊆ q.mask i := by
  rcases (q.label.cone w).mp hw with rfl|h
  · rw [mask, ite_eq_left (q.label.height.symm.trans he),q.label.rank]
  · rw [mask, ite_eq_right (fun e ↦ (q.good.height w h).ne (e.trans he.symm))]
    exact q.good.fits w h i he

/-- Under a common marker bound, any open neighbourhood of the limit must meet the
family. -/
theorem hits {a : Rank} (ha : (lim f v).rank < a) (hr : ∀ r, (v r).rank < a)
    (h : ∀ i : Coord, ∃ S : Finset (Letter i.2.2), S.card ≤ width (u s) (weight i) ∧
      (s = i.1 → Γ a i.2.1 i.2.2 ⊆ S) ∧ (lim f v).mask i ⊆ S ∧ ∀ r, (v r).mask i ⊆ S)
    {U : Set HeDcpo} (ho : IsOpen U) (hz : (lim f v).x ∈ U) : ∃ r, (v r).x ∈ U := by
  by_contra! hbad
  have b : Fan (lim f v).x (range (fun r ↦ (v r).x)) a := by
    constructor
    · rintro _ ⟨r,rfl⟩
      exact (v r).label.height.trans (lim f v).label.height.symm
    · rintro _ ⟨r,rfl⟩ he
      exact hbad r (ho.1 he hz)
    · rintro _ (rfl|⟨r,rfl⟩)
      · exact (lim f v).label.rank.trans_lt ha
      exact (v r).label.rank.trans_lt (hr r)
    · intro F hF
      have he : ∀ᶠ r in (f : Filter α), ∀ w ∈ (F : Set HeDcpo), ¬(v r).x ≤ w :=
        (eventually_all_finite F.finite_toSet).mpr fun w hw ↦ avoid f v w (hF w hw)
      obtain ⟨r,hr'⟩ := he.exists
      exact ⟨_,mem_range_self r,hr'⟩
    · intro i
      rw [(lim f v).label.height]
      obtain ⟨S,hS,ha',hw,hv⟩ := h i
      refine ⟨S,hS,ha',?_⟩
      rintro _ (rfl|⟨r,rfl⟩) y hy he
      · exact ((lim f v).mask_cone i y hy he).trans hw
      exact ((v r).mask_cone i y hy he).trans (hv r)
  obtain ⟨_,⟨r,rfl⟩,h'⟩ := b.hits ho hz
  exact hbad r h'


/-- At the parameter height we can budget for the new block, the limiting rank and
one further rank at once. At other heights we need only the array of the limit. -/
theorem base (w : Param s) (a b : Rank) (i : Coord) : ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (p s) (weight i) ∧ (s = i.1 → Γ a i.2.1 i.2.2 ⊆ S) ∧
      w.mask i ⊆ S ∧ (s = i.1 → Γ b i.2.1 i.2.2 ⊆ S) := by
  by_cases he : s = i.1
  · let m := fun r ↦ Γ r i.2.1 i.2.2
    refine ⟨m a ∪ (m w.rank ∪ m b),?_,fun _ ↦ Finset.subset_union_left,?_,
      fun _ ↦ Finset.subset_union_right.trans Finset.subset_union_right⟩
    · apply (Finset.card_union_le _ _).trans
      apply (add_le_add le_rfl (Finset.card_union_le _ _)).trans
      have ha : (m a).card ≤ _ := marker_le a i
      have hw : (m w.rank).card ≤ _ := marker_le w.rank i
      have hb : (m b).card ≤ _ := marker_le b i
      have := margin s i
      omega
    · rw [mask,ite_eq_left he]
      exact Finset.subset_union_left.trans Finset.subset_union_right
  exact ⟨w.mask i,w.mask_bound i,fun h ↦ (he h).elim,Finset.Subset.refl _,fun h ↦ (he h).elim⟩

theorem fixed_hits (hg : ∀ r, (v r).g = (lim f v).g)
    {U : Set HeDcpo} (ho : IsOpen U) (hz : (lim f v).x ∈ U) : ∃ r, (v r).x ∈ U := by
  obtain ⟨a,ha⟩ := later fun _ ↦ (lim f v).rank
  apply hits f v (ha 0) (fun r ↦ (rank_eq (hg r)).trans_lt (ha 0)) _ ho hz
  intro i
  obtain ⟨S,hS,hm,hw,_⟩ := (lim f v).base a a i
  refine ⟨S,hS.trans (width_mono (p_lt s).le _),hm,hw,fun r ↦ ?_⟩
  simpa only [mask, hg r, rank_eq (hg r)] using hw

end Param

end TopologyByExample.HeDcpo

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HeDiagonal
section _Consolidated_002

/-!
# A diagonal argument for compactness of the parameter space


This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology

namespace TopologyByExample.HeDcpo

open He


namespace Param

variable {s : ℚ}

private def budget (s : ℚ) (i : Coord) := width (u s - p s) (weight i) - 1

private theorem budget_small (s : ℚ) (n : ℕ) : {i | budget s i ≤ n}.Finite := by
  have hp := sub_pos.mpr (p_lt s)
  obtain ⟨m,hm⟩ := exists_nat_gt (((n : ℝ) + 2) / (u s - p s))
  apply (finite_weight m).subset
  intro i hi
  change weight i ≤ m
  by_contra! h
  have he : n + 2 ≤ ⌊(u s - p s) * weight i⌋₊ := by
    apply Nat.le_floor
    push_cast
    rw [mul_comm]
    exact ((div_lt_iff₀ hp).mp hm).le.trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h.le) hp.le)
  change 2 ^ ⌊(u s - p s) * weight i⌋₊ - 1 ≤ n at hi
  have := @Nat.lt_two_pow_self ⌊(u s - p s) * weight i⌋₊
  omega

private theorem budget_large (s : ℚ) (i : Coord) :
    (budget s i + 1) * width (p s) (weight i) ≤ width (u s) (weight i) := by
  have hp : 0 ≤ p s := by linarith [p_low s, ε_pos]
  have h := width_mul (sub_nonneg.mpr (p_lt s).le) hp (weight i)
  rw [sub_add_cancel] at h
  apply le_trans _ h
  apply Nat.mul_le_mul_right
  exact (Nat.sub_add_cancel (show 1 ≤ width (u s - p s) (weight i) by
    exact Nat.one_le_two_pow)).le

private def seqFilter := Ultrafilter.of (atTop : Filter ℕ)

private theorem seq_hits (v : ℕ → Param s)
    (hc : ∀ i, ∀ n ≥ budget s i, (v n).mask i = (v (budget s i)).mask i)
    {U : Set HeDcpo} (ho : IsOpen U) (hz : (lim seqFilter v).x ∈ U) :
    ∃ r, (v r).x ∈ U := by
  let w := lim seqFilter v
  obtain ⟨a,ha⟩ := later fun n ↦ max w.rank (v n).rank
  apply hits seqFilter v ((le_max_left _ _).trans_lt (ha 0))
    (fun n ↦ (le_max_right _ _).trans_lt (ha n)) _ ho hz
  intro i
  let k := budget s i
  obtain ⟨S,hS,hm,hw,hk⟩ := w.base a (v k).rank i
  have hsub : (v k).mask i ⊆ S := by
    by_cases hi : s = i.1
    · rw [mask,ite_eq_left hi]
      exact hk hi
    obtain ⟨n,hn,he⟩ := ((lim_g seqFilter v i).and
      ((eventually_ge_atTop k).filter_mono (Ultrafilter.of_le _))).exists
    rw [← hc i n he, mask, ite_eq_right hi,hn]
    simpa only [w,mask,ite_eq_right hi] using hw
  let D := (Finset.range k).biUnion fun n ↦ (v n).mask i
  refine ⟨D ∪ S,?_,fun e ↦ (hm e).trans Finset.subset_union_right,
    hw.trans Finset.subset_union_right,fun n ↦ ?_⟩
  · have hd : D.card ≤ k * width (p s) (weight i) := by
      apply Finset.card_biUnion_le.trans
      apply le_trans (Finset.sum_le_sum (fun n _ ↦ (v n).mask_bound i))
      simp
    apply (Finset.card_union_le _ _).trans
    apply (add_le_add hd hS).trans
    rw [← Nat.succ_mul]
    exact budget_large s i
  · rcases lt_or_ge n k with h|h
    · exact Finset.Subset.trans (fun _ hx ↦
        Finset.mem_biUnion.mpr ⟨n,Finset.mem_range.mpr h,hx⟩) Finset.subset_union_left
    rw [hc i n h]
    exact hsub.trans Finset.subset_union_right


variable {α : Type} (f : Ultrafilter α) (v : α → Param s)

private theorem approximate {U : Set HeDcpo} (ho : IsOpen U)
    (hbad : ∀ᶠ r in (f : Filter α), (v r).x ∉ U) (F : Finset HeDcpo) :
    ∃ q : Param s, q.g = (lim f v).g ∧ q.x ∉ U ∧
      ∀ y ∈ F, (y ∈ q.E ↔ y ∈ (lim f v).E) := by
  obtain ⟨m,hm⟩ := array_choice f (fun r ↦ (v r).mask)
  have hf := (eventually_all_finite F.finite_toSet).mpr fun y _ ↦ lim_agree f v y
  have hex (n : ℕ) := ((hbad.and hf).and
    ((eventually_all_finite (budget_small s n)).mpr fun i _ ↦
      (hm i).and (lim_g f v i))).exists
  choose r hr hr' using hex
  let q := fun n ↦ v (r n)
  refine ⟨lim seqFilter q,?_,?_,?_⟩
  · funext i
    obtain ⟨n,hn,he⟩ := ((lim_g seqFilter q i).and
      ((eventually_ge_atTop (budget s i)).filter_mono (Ultrafilter.of_le _))).exists
    exact hn.symm.trans (hr' n i he).2
  · intro h
    obtain ⟨n,hn⟩ := seq_hits q (fun i n he ↦
      (hr' n i he).1.trans (hr' _ i (le_refl (budget s i))).1.symm) ho h
    exact (hr n).1 hn
  · intro y hy
    obtain ⟨n,hn⟩ := (lim_agree seqFilter q y).exists
    exact hn.symm.trans ((hr n).2 y hy)

/-- The point assigned to the limiting parameter is a limit in the Scott topology. -/
theorem tendsto_x : Tendsto (fun r ↦ (v r).x) (f : Filter α) (𝓝 (lim f v).x) := by
  refine tendsto_nhds.mpr fun U ho hz ↦ ?_
  by_contra hn
  have hb : ∀ᶠ r in (f : Filter α), (v r).x ∉ U := Ultrafilter.eventually_not.mpr hn
  choose q hg hout he using approximate f v ho hb
  let μ := Ultrafilter.of (atTop : Filter (Finset HeDcpo))
  have heq : lim μ q = lim f v := by
    apply Param.ext
    · funext i
      obtain ⟨F,hF⟩ := (lim_g μ q i).exists
      rw [← hF,hg]
    · ext y
      obtain ⟨F,hF,hF'⟩ := ((lim_agree μ q y).and
        ((eventually_ge_atTop ({y} : Finset HeDcpo)).filter_mono (Ultrafilter.of_le _))).exists
      exact hF.symm.trans (he F y (hF' (Finset.mem_singleton_self _)))
  obtain ⟨F,hF⟩ := fixed_hits μ q (fun F ↦ by rw [heq,hg]) ho (heq.symm ▸ hz)
  exact hout F hF

end Param

end TopologyByExample.HeDcpo

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HeCompact
section _Consolidated_003

/-!
# Local compactness of He's dcpo


This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology

namespace TopologyByExample.HeDcpo

open He


/-- The saturation of the points at a given parameter level avoiding a finite
set in their strict upper sets. -/
def K (s : ℚ) (F : Finset HeDcpo) := {y : HeDcpo |
  ∃ v : Param s, (∀ w ∈ F, w ∉ v.E) ∧ v.x ≤ y}

theorem compact_K (s : ℚ) (F : Finset HeDcpo) : IsCompact (K s F) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  have he : ∀ᶠ y in (f : Filter HeDcpo), y ∈ K s F := hf
  obtain ⟨_,v₀,_⟩ := he.exists
  let : Nonempty (Param s) := ⟨v₀⟩
  have hex (y) (hy : y ∈ K s F) : ∃ v : Param s, (∀ w ∈ F, w ∉ v.E) ∧ v.x ≤ y := hy
  choose! v hv hv' using hex
  refine ⟨(Param.lim f v).x, ⟨Param.lim f v,?_,le_rfl⟩,?_⟩
  · intro w hw h
    obtain ⟨y,hy,hy'⟩ := (he.and ((Param.lim_E f v w).mp h)).exists
    exact hv y hy w hw hy'
  · change Tendsto id (f : Filter HeDcpo) _
    refine tendsto_nhds.mpr fun U ho hz ↦ ?_
    have ht := (Param.tendsto_x f v).eventually (ho.eventually_mem hz)
    exact (he.and ht).mono fun y hy ↦ ho.1 (hv' y hy.1) hy.2

theorem W_subset_K (s : ℚ) (F : Finset HeDcpo) : W s F ⊆ K s F := by
  intro y hy
  obtain ⟨v,hv⟩ := Param.above y hy.1
  exact ⟨v,fun w hw he ↦ hy.2 w hw (hv ▸ he : w ∈ Ici y),
    (v.label.cone y).mpr (Or.inr (hv.symm ▸ self_mem_Ici))⟩

/-- Finite exclusions suffice to put a compact neighbourhood inside a given open
neighbourhood. -/
theorem basis {U : Set HeDcpo} (ho : IsOpen U) {z} (hz : z ∈ U) :
    ∃ s F, z ∈ W s F ∧ K s F ⊆ U := by
  classical
  obtain ⟨s,hs,hsub⟩ := lower_level ho hz
  let A := {y | ¬z ≤ y}
  by_contra! hn
  have hex (F : Finset A) : ∃ v : Param s, (∀ w ∈ F, w.val ∉ v.E) ∧ v.x ∉ U := by
    have hw : z ∈ W s (F.image Subtype.val) := by
      refine ⟨hs,fun w hw ↦ ?_⟩
      obtain ⟨y,_,rfl⟩ := Finset.mem_image.mp hw
      exact y.property
    obtain ⟨y,⟨v,hv,hy⟩,hy'⟩ := not_subset.mp (hn s _ hw)
    exact ⟨v,fun w h ↦ hv w (Finset.mem_image_of_mem _ h),fun hu ↦ hy' (ho.1 hy hu)⟩
  choose v hv hv' using hex
  let f := Ultrafilter.of (atTop : Filter (Finset A))
  have he : (Param.lim f v).E ⊆ Ici z := by
    intro w hw
    by_contra h
    let y : A := ⟨w,h⟩
    obtain ⟨F,hF,hF'⟩ := (((Param.lim_E f v w).mp hw).and
      ((eventually_ge_atTop ({y} : Finset A)).filter_mono (Ultrafilter.of_le _))).exists
    exact hv F y (hF' (Finset.mem_singleton_self _)) hF
  obtain ⟨F,hF⟩ := ((Param.tendsto_x f v).eventually
    (ho.eventually_mem (hsub _ he))).exists
  exact hv' F hF

instance : LocallyCompactSpace HeDcpo where
  local_compact_nhds z U hu := by
    obtain ⟨V,hv,ho,hz⟩ := mem_nhds_iff.mp hu
    obtain ⟨s,F,hw,hk⟩ := basis ho hz
    exact ⟨K s F,mem_of_superset ((open_W s F).mem_nhds hw) (W_subset_K s F),
      hk.trans hv,compact_K s F⟩

end TopologyByExample.HeDcpo

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.KannanBranches
section _Consolidated_004

/-!
# The Kannan–Rajagopalan–Hart space with a branching fan of roots

Refine the topology at the upper end on the nonnegative roots only.
The propagation argument from KannanPropagation still works since an
open set meeting a layer meets it at a nonroot. The nonnegative roots
and the upper end now form a closed subspace failing the k-Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

namespace CoverGames

/-- Extend a relative open set by including all points outside the closed subspace. -/
theorem kLindelof_closed {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) (h : CountableSubcover .compact Y) :
    CountableSubcover .compact X := by
  constructor
  intro U hu
  let enlarge (A : Set X) := (f '' Aᶜ)ᶜ
  have back (A) : f ⁻¹' enlarge A = A := by
    simp [enlarge, hf.injective.preimage_image]
  have hl : Legal .compact (enlarge '' U) := by
    refine ⟨hu.1.image _, ?_, ?_, ?_⟩
    · rintro _ ⟨A, ha, rfl⟩
      exact (hf.isClosedMap _ (hu.2.1 _ ha).isClosed_compl).isOpen_compl
    · rintro _ ⟨A, ha, he⟩
      have hu' := back A
      rw [he, preimage_univ] at hu'
      exact hu.2.2.1 (by simp) (hu'.symm ▸ ha)
    intro K hk
    obtain ⟨A, ha, hs⟩ := hu.2.2.2 _ (hf.isCompact_preimage hk)
    refine ⟨_, mem_image_of_mem _ ha, ?_⟩
    rintro _ h ⟨x, hx, rfl⟩
    exact hx (hs h)
  obtain ⟨V, hv, hc, cover⟩ := h.out _ hl
  refine ⟨Set.preimage f '' V, ?_, hc.image _, ?_⟩
  · rintro _ ⟨B, hb, rfl⟩
    obtain ⟨A, ha, rfl⟩ := hv hb
    rwa [show Set.preimage f (enlarge A) = A from back A]
  intro K hk
  obtain ⟨A, ha, hs⟩ := cover _ ((show IsCompact K from hk).image hf.continuous)
  exact ⟨_, mem_image_of_mem _ ha, image_subset_iff.mp hs⟩

end CoverGames

namespace KannanBranches

open Kannan Kannan.Space

/-- A numbering of the finite words. -/
def index := Kannan.reindex BranchFan.Node ℕ

/-- The fan points viewed in the original space. -/
def place : BranchFan.Space → Kannan.Space
  | .tip => top
  | .pt s => pt (index s) []

private theorem place_injective : Function.Injective place := by
  rintro (s | _) (t | _) h <;>
    simp only [place, pt.injEq, Nat.cast_inj, index.injective.eq_iff, and_true,
      BranchFan.Space.pt.injEq, reduceCtorEq] at *
  exact h

/-- The refined space has the same points. -/
def Space := Kannan.Space

/-- The identity on the underlying set. -/
def old : Kannan.Space ≃ Space := Equiv.refl _

/-- The nonnegative roots and the positive end. -/
def embed : BranchFan.Space → Space := old ∘ place

instance : Countable Space := old.surjective.countable
instance : Nontrivial Space := old.injective.nontrivial

/-- Only the requirement on the nonnegative roots at the positive end changes. -/
structure Open (U : Set Space) : Prop where
  /-- Unchanged topology away from the upper end. -/
  away : IsOpen ((old ⁻¹' U) ∩ {top}ᶜ)
  /-- All sufficiently late nonroots still belong. -/
  high : old top ∈ U → ∀ᶠ i : ℤ in atTop, ∀ x ≠ [], old (pt i x) ∈ U
  /-- On the nonnegative roots use the branching fan condition. -/
  roots : IsOpen (embed ⁻¹' U)

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := ⟨by simp,
    fun _ ↦ Eventually.of_forall fun _ _ _ ↦ trivial, isOpen_univ⟩
  isOpen_inter U V hu hv := by
    refine ⟨?_, fun ht ↦ ?_, hu.roots.inter hv.roots⟩
    · rw [preimage_inter, inter_inter_distrib_right]
      exact hu.away.inter hv.away
    filter_upwards [hu.high ht.1, hv.high ht.2] with i hi hj
    exact fun x hx ↦ ⟨hi x hx, hj x hx⟩
  isOpen_sUnion U hu := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion, iUnion_inter]
      simp_rw [iUnion_inter]
      exact isOpen_biUnion fun V hv ↦ (hu _ hv).away
    · rintro ⟨V, hv, ht⟩
      exact ((hu _ hv).high ht).mono fun i hi x hx ↦ mem_sUnion_of_mem (hi x hx) hv
    rw [preimage_sUnion]
    exact isOpen_biUnion fun V hv ↦ (hu _ hv).roots

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

private theorem project_cont : Continuous old.symm := by
  refine continuous_def.mpr fun U hu ↦ op.mpr ⟨hu.inter isOpen_compl_singleton,
    fun ht ↦ ((open_iff.mp hu).upper ht).mono fun _ hi x _ ↦ hi x, BranchFan.open_iff.mpr ?_⟩
  intro ht s hs
  have hinj : Function.Injective s :=
    (strictMono_nat_of_lt_succ (f := fun n ↦ (s n).length) fun n ↦
      (BranchFan.grows hs (Nat.lt_succ_self n)).2).injective.of_comp
  have he := (show Tendsto (Nat.cast : ℕ → ℤ) atTop atTop from
    tendsto_natCast_atTop_atTop).comp (index.injective.comp hinj).nat_tendsto_atTop
  exact (he.eventually ((open_iff.mp hu).upper ht)).mono fun n hn ↦ hn []

instance : T2Space Space := T2Space.of_injective_continuous old.symm.injective project_cont

/-- On the nonnegative roots the fan is a closed subspace. -/
theorem closed_embedding : IsClosedEmbedding embed := by
  have hi : Function.Injective embed := old.injective.comp place_injective
  refine .of_continuous_injective_isClosedMap
    (continuous_def.mpr fun U hu ↦ (op.mp hu).roots) hi ?_
  intro A ha
  have miss {i : ℤ} {x : Node} (h : x ≠ [] ∨ i < 0) : old (pt i x) ∉ embed '' A := by
    rintro ⟨s, _, he⟩
    have he' : place s = pt i x := old.injective he
    cases s with
    | tip => cases he'
    | pt t =>
      obtain ⟨rfl, rfl⟩ := pt.inj he'
      simp at h
      omega
  refine isOpen_compl_iff.mp (op.mpr ⟨open_iff.mpr ⟨?_, ?_, ?_, ?_⟩, ?_, ?_⟩)
  · exact fun i x _ ↦ Eventually.of_forall fun d ↦
      ⟨miss (.inl (by simp)), by simp⟩
  · intro i _ x _ _ s
    refine Eventually.of_forall fun b y hy ↦ ⟨miss (.inl ?_), by simp⟩
    rintro rfl
    simp [arm] at hy
  · intro _
    filter_upwards [eventually_lt_atBot (0 : ℤ)] with i hi
    exact fun _ ↦ ⟨miss (.inr hi), by simp⟩
  · exact fun h ↦ (h.2 rfl).elim
  · exact fun _ ↦ Eventually.of_forall fun _ _ h ↦ miss (.inl h)
  rw [preimage_compl, hi.preimage_image]
  exact ha.isOpen_compl

/-- A k-cover witnessing the failure on the fan obstructs the same property here. -/
theorem not_kLindelof : ¬ CoverGames.CountableSubcover .compact Space :=
  fun h ↦ BranchFan.not_kLindelof (CoverGames.kLindelof_closed closed_embedding h)

private structure Good (f : Kannan.Space → Kannan.Space) : Prop where
  localAt : ∀ x, x ≠ top → ContinuousAt f x
  high : ∀ U : Set Kannan.Space, IsOpen U → f top ∈ U →
    ∀ᶠ i : ℤ in atTop, ∀ x ≠ [], f (pt i x) ∈ U

variable {f : Kannan.Space → Kannan.Space} {i j : ℤ} {t : Kannan.Space}

private theorem Good.restrict (hf : Good f) {V U : Set Kannan.Space} (hv : IsOpen V)
    (hm : ∀ z ∈ V, z ≠ top) (hu : IsOpen U) : IsOpen (V ∩ f ⁻¹' U) :=
  isOpen_iff_mem_nhds.mpr fun _ hz ↦
    inter_mem (hv.mem_nhds hz.1) (hf.localAt _ (hm _ hz.1) (hu.mem_nhds hz.2))

private theorem Good.moved (hf : Good f) :
    IsOpen {z | z ≠ top ∧ f z ≠ z} := by
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  obtain ⟨U, V, hu, hv, hfz, hzv, hd⟩ := t2_separation hz.2
  filter_upwards [isOpen_compl_singleton.mem_nhds hz.1, hv.mem_nhds hzv,
    hf.localAt _ hz.1 (hu.mem_nhds hfz)] with w hw hwv hwu
  exact ⟨hw, fun he ↦ disjoint_left.mp hd (he ▸ hwu) hwv⟩

-- Propagate constant values as in KannanPropagation, with continuity only off the upper end.
private theorem constant_children (hf : Good f)
    {i j : ℤ} {x y : Node} (he : f (pt i x) = pt j y) (hn : pt i x ≠ pt j y)
    (h : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ∈ layer j) :
    ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) = pt j y := by
  by_contra ha
  have hb : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ≠ pt j y :=
    Ultrafilter.compl_mem_iff_notMem.mpr ha
  apply u_ne hn (fun d ↦ project j y (f (pt i (d :: x))))
  apply Ultrafilter.eq_of_le
  intro S hs
  have ht := (hf.localAt (pt i x) (by simp)).tendsto.comp (child_tendsto i x)
  rw [he] at ht
  apply Ultrafilter.mem_map.mpr
  filter_upwards [h, hb, ht.eventually (test_child j y hs)] with d hd hd' h'
  exact h' hd hd'

private theorem one_layer (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hsub : ∀ z ∈ V, f z ≠ z) (him : ∀ z, pt i z ∈ V → f (pt i z) ∈ layer j)
    {z : Node} (hz : pt i z ∈ V) : Patch f i (f (pt i z)) := by
  obtain ⟨y, hy⟩ := him z hz
  rw [← hy]
  refine ⟨{w | pt i w ∈ V ∧ f (pt i w) = pt j y}, ?_, ⟨z, hz, hy.symm⟩,
    fun _ hw ↦ hw.2⟩
  rintro w ⟨hw, he⟩
  have hl := (open_iff.mp hv).tree i w hw
  exact hl.and (constant_children hf he (fun e ↦ hsub _ hw (he.trans e.symm))
    (hl.mono fun _ h' ↦ him _ h'))

private theorem moved_patch (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hmv : ∀ z ∈ V, z ≠ top)
    (hsub : ∀ z ∈ V, f z ≠ z) (h : ∃ x, pt i x ∈ V) :
    ∃ x, pt i x ∈ V ∧ Patch f i (f (pt i x)) := by
  classical
  by_cases hodd : ∃ (z : Node) (k : ℤ), pt i z ∈ V ∧ k % 2 = 1 ∧ f (pt i z) ∈ layer k
  · obtain ⟨z, k, hz, hk, hm⟩ := hodd
    exact ⟨z, hz, one_layer hf (hf.restrict hv hmv (odd_open hk))
      (fun _ h' ↦ hsub _ h'.1) (j := k) (fun _ h' ↦ h'.2) ⟨hz, hm⟩⟩
  by_cases hfin : ∃ (z : Node) (k : ℤ) (y : Node), pt i z ∈ V ∧ f (pt i z) = pt k y
  · obtain ⟨z, k, y, hz, he⟩ := hfin
    have hk : k % 2 = 0 := by
      by_contra hn
      exact hodd ⟨z, k, hz, by omega, y, he.symm⟩
    refine ⟨z, hz, one_layer hf (hf.restrict hv hmv (band_open hk))
      (fun _ h' ↦ hsub _ h'.1) (j := k) ?_ ⟨hz, ?_⟩⟩
    · exact fun a ha ↦ even_image (fun l hl hm ↦ hodd ⟨a, l, ha.1, hl, hm⟩) hk ha.2
    rw [mem_preimage, he]
    exact ⟨by omega, by omega⟩
  push Not at hfin
  obtain ⟨x, hx⟩ := h
  have ends (w : Node) (hw : pt i w ∈ V) : f (pt i w) = top ∨ f (pt i w) = bot := by
    cases he : f (pt i w) with
    | pt k y => exact (hfin w k y hw he).elim
    | top => exact .inl rfl
    | bot => exact .inr rfl
  obtain ⟨b, hn, hb⟩ : ∃ b : Kannan.Space, f (pt i x) ≠ b ∧
      ∀ w, pt i w ∈ V → f (pt i w) ≠ b → f (pt i w) = f (pt i x) := by
    rcases ends x hx with h | h
    · exact ⟨bot, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_right hn).trans h.symm⟩
    exact ⟨top, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_left hn).trans h.symm⟩
  let W := V ∩ f ⁻¹' {b}ᶜ
  have hw : IsOpen W := hf.restrict hv hmv isOpen_compl_singleton
  exact ⟨x, hx, pt i ⁻¹' W, fun _ h' ↦ (open_iff.mp hw).tree _ _ h',
    ⟨x, hx, hn⟩, fun w h' ↦ hb w h'.1 h'.2⟩


private theorem neighbour (hf : Good f) (hi : i % 2 = 1)
    (hj : j = i + 1 ∨ j = i - 1) (h : Patch f i t) :
    ∃ x, pt j x ≠ t ∧ f (pt j x) = t := by
  obtain ⟨A, ha, hn, hh⟩ := h
  obtain ⟨x, hx, hc⟩ := hit_even hi hj ha hn t
  refine ⟨x, hx, ?_⟩
  by_contra he
  obtain ⟨_, hz, y, hy, rfl⟩ := mem_closure_iff_nhds.mp hc _
    (hf.localAt _ (by simp) (isOpen_compl_singleton.mem_nhds he))
  exact hz (hh _ hy)

private theorem joint (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hall : ∀ i : ℤ, ∃ x, pt i x ∈ V) {a : Kannan.Space} (ha : a = top ∨ a = bot)
    {U W : Set Kannan.Space} (hu : IsOpen U) (hw : IsOpen W)
    (hfa : f a ∈ U) (hwa : a ∈ W) : ∃ z ∈ V, f z ∈ U ∧ z ∈ W := by
  rcases ha with rfl | rfl
  · obtain ⟨i, hi, hi'⟩ := ((hf.high _ hu hfa).and ((open_iff.mp hw).upper hwa)).exists
    obtain ⟨x, hx⟩ := hall i
    obtain ⟨d, hd⟩ := ((open_iff.mp hv).tree i _ hx).exists
    exact ⟨_, hd, hi _ (by simp), hi' _⟩
  obtain ⟨z, ⟨hz, hz'⟩, hzv⟩ := mem_closure_iff_nhds.mp (ends hall).2 _
    (inter_mem (hf.localAt bot (by simp) (hu.mem_nhds hfa)) (hw.mem_nhds hwa))
  exact ⟨z, hzv, hz, hz'⟩

private theorem ends_moved (hf : Good f) {x : Node} (hx : f (pt i x) ≠ pt i x) :
    f top = f (pt i x) ∧ f bot = f (pt i x) := by
  have aux (a : Kannan.Space) (ha : a = top ∨ a = bot) : f a = f (pt i x) := by
    by_contra hn
    obtain ⟨S, T, hs, ht, hfa, hft, hd⟩ := t2_separation hn
    let V := {z | z ≠ top ∧ f z ≠ z} ∩ f ⁻¹' T
    have hv : IsOpen V := hf.restrict hf.moved (fun _ h ↦ h.1) ht
    have hall : ∀ k : ℤ, ∃ y, pt k y ∈ V := by
      refine all_layers hv ⟨x, ⟨by simp, hx⟩, hft⟩ ?_
      intro k hk hm j hj
      obtain ⟨z, hz, hp⟩ := moved_patch hf hv (fun _ h ↦ h.1.1) (fun _ h ↦ h.1.2) hm
      obtain ⟨w, hw, he⟩ := neighbour hf hk hj hp
      refine ⟨w, ⟨by simp, fun e ↦ hw (e.symm.trans he)⟩, ?_⟩
      change f (pt j w) ∈ T
      rw [he]
      exact hz.2
    obtain ⟨z, hz, hfz,_⟩ := joint hf hv hall ha hs isOpen_univ hfa (mem_univ _)
    exact disjoint_left.mp hd hfz hz.2
  exact ⟨aux _ (.inl rfl), aux _ (.inr rfl)⟩

private theorem ends_fixed (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hall : ∀ i : ℤ, ∃ x, pt i x ∈ V) (hfix : ∀ z ∈ V, f z = z) :
    f top = top ∧ f bot = bot := by
  have aux (a : Kannan.Space) (ha : a = top ∨ a = bot) : f a = a := by
    by_contra hn
    obtain ⟨U, W, hu, hw, hfa, hwa, hd⟩ := t2_separation hn
    obtain ⟨z, hz, hfz, hwz⟩ := joint hf hv hall ha hu hw hfa hwa
    exact disjoint_left.mp hd (hfix z hz ▸ hfz) hwz
  exact ⟨aux _ (.inl rfl), aux _ (.inr rfl)⟩

private theorem classify (hf : Good f) : f = id ∨ ∃ t, ∀ z, f z = t := by
  by_cases he : ∀ i x, f (pt i x) = pt i x
  · have hall (i) : ∃ x, pt i x ∈ ({top, bot}ᶜ : Set Kannan.Space) := ⟨[], by simp⟩
    have hend := ends_fixed hf (show IsClosed ({top, bot} : Set Kannan.Space) from
      (finite_singleton bot).insert top |>.isClosed).isOpen_compl hall (by
      rintro (a | a | ⟨i, x⟩) h
      · simp at h
      · simp at h
      exact he _ _)
    left
    funext z
    cases z with
    | top => exact hend.1
    | bot => exact hend.2
    | pt i x => exact he _ _
  push Not at he
  obtain ⟨i, x, hx⟩ := he
  obtain ⟨ht, hb⟩ := ends_moved hf hx
  let t := f (pt i x)
  refine .inr ⟨t, fun z ↦ ?_⟩
  by_contra hn
  let U := {top}ᶜ ∩ f ⁻¹' {t}ᶜ
  have hu : IsOpen U :=
    hf.restrict isOpen_compl_singleton (fun _ h ↦ h) isOpen_compl_singleton
  have fixed : ∀ a ∈ U, f a = a := by
    rintro (a | a | ⟨k, y⟩) ha
    · exact (ha.2 hb).elim
    · exact (ha.1 rfl).elim
    by_contra h
    exact ha.2 ((ends_moved hf h).1.symm.trans ht)
  have hz : z ∈ U := ⟨fun h ↦ hn ((show z = top from h).symm ▸ ht), hn⟩
  obtain ⟨k, _, hk⟩ := odd_meets hu ⟨z, hz⟩
  have hall : ∀ j : ℤ, ∃ y, pt j y ∈ U := by
    refine all_layers hu hk ?_
    intro l hl hm j hj
    have ha : TreeOpen l (pt l ⁻¹' U) := fun _ h ↦ (open_iff.mp hu).tree _ _ h
    obtain ⟨w, hw, hc⟩ := hit_even hl hj ha hm t
    refine ⟨w, by simp, fun e ↦ ?_⟩
    have hmov : pt j w ∈ {z | z ≠ top ∧ f z ≠ z} :=
      ⟨by simp, fun h ↦ hw (h.symm.trans e)⟩
    obtain ⟨q, hq, hq'⟩ := mem_closure_iff.mp (closure_mono (image_preimage_subset _ U) hc)
      _ hf.moved hmov
    exact hq.2 (fixed q hq')
  obtain ⟨ht', hb'⟩ := ends_fixed hf hu hall fixed
  exact Kannan.Space.noConfusion (ht'.symm.trans (ht.trans (hb.symm.trans hb')))

/-- As for the original Kannan space, every self-map is constant or the identity. -/
theorem rigid (g : Space → Space) (hg : Continuous g) :
    g = id ∨ ∃ t, ∀ z, g z = t := by
  let f := old.symm ∘ g ∘ old
  have hf : Good f := by
    constructor
    · intro x hx
      apply tendsto_nhds.mpr
      intro U hu hfx
      have ho := op.mp ((hu.preimage project_cont).preimage hg)
      exact mem_of_superset (ho.away.mem_nhds ⟨hfx, hx⟩) inter_subset_left
    intro U hu hft
    exact (op.mp ((hu.preimage project_cont).preimage hg)).high hft
  rcases classify hf with h | ⟨t, h⟩
  · exact .inl h
  exact .inr ⟨old t, h⟩

instance : CountableEndomorphisms Space := by
  let g : Option Space → C(Space, Space)
    | none => ContinuousMap.id _
    | some t => ContinuousMap.const _ t
  have hs : Function.Surjective g := by
    intro f
    rcases rigid f f.continuous with h | ⟨t, h⟩
    · exact ⟨none, ContinuousMap.ext fun x ↦ (congrFun h x).symm⟩
    exact ⟨some t, ContinuousMap.ext fun x ↦ (h x).symm⟩
  exact ⟨hs.countable⟩

end KannanBranches

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.KannanGrid
section _Consolidated_005

/-!
# A Kannan grid with countably many self-maps and a translation of infinite order

Glue copies along three families of parallels in the integer grid. Kannan rigidity and
propagation force a nonconstant self-map to act on the grid preserving each parallelism.
Its action is therefore a common integral dilation (possibly zero) followed by a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.KannanGrid

open Kannan.Space

/-- The space used in each copy. -/
abbrev Base := Kannan.Space

/-- The integer grid indexing the copies. -/
abbrev Index := ℤ × ℤ

open scoped Classical in
/-- At two roots per family, retain only the appropriate invariant. -/
def canon (x : Base) (a : Index) : Index :=
  if x = pt 0 [] ∨ x = pt 1 [] then (a.1, 0)
  else if x = pt 2 [] ∨ x = pt 3 [] then (0, a.2)
  else if x = pt 4 [] ∨ x = pt 5 [] then (a.1 + a.2, 0)
  else a

/-- Canonical labels are fixed on a second reduction. -/
theorem idem (x : Base) (a : Index) : canon x (canon x a) = canon x a := by
  unfold canon
  split_ifs <;> simp

private def marks : Set Base := {pt 0 [], pt 1 [], pt 2 [], pt 3 [], pt 4 [], pt 5 []}

private theorem fin : marks.Finite := by simp [marks]

private theorem free {x : Base} (h : x ∉ marks) (a : Index) : canon x a = a := by
  simp [marks] at h
  simp [canon, h]

/-- A point records its position and the canonical label at that position. -/
@[ext]
structure Space where
  /-- Position in the Kannan space. -/
  base : Base
  /-- Label of the copy, reduced at the six marked positions. -/
  label : Index
  /-- At a marked position, the label has already been reduced. -/
  fixed : canon base label = label

/-- Include one copy of the Kannan space. -/
def chart (a : Index) (x : Base) : Space := ⟨x, canon x a, idem x a⟩

private theorem chart_self (z : Space) : chart z.label z.base = z :=
  Space.ext rfl z.fixed

private theorem chart_eq {a b : Index} {x : Base} :
    chart a x = chart b x ↔ canon x a = canon x b :=
  ⟨fun h ↦ congrArg Space.label h, fun h ↦ Space.ext rfl h⟩

instance : Nontrivial Space :=
  ⟨chart 0 top, chart 0 bot, fun h ↦ by simpa [chart] using congrArg Space.base h⟩

instance : Countable Space :=
  Function.Injective.countable (f := fun z : Space ↦ (z.base, z.label))
    fun _ _ h ↦ Space.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

instance : TopologicalSpace Space where
  IsOpen U := ∀ a, IsOpen (chart a ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hu hv := fun a ↦ (hu a).inter (hv a)
  isOpen_sUnion S hs := by
    intro a
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ hs U hu a

private theorem op {U : Set Space} : IsOpen U ↔ ∀ a, IsOpen (chart a ⁻¹' U) := Iff.rfl

private theorem cont (a : Index) : Continuous (chart a) :=
  continuous_def.mpr fun _ hu ↦ (op.mp hu) a

private theorem along {Y : Type*} [TopologicalSpace Y] {f : Space → Y}
    (h : ∀ a, Continuous (f ∘ chart a)) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ op.mpr fun a ↦ hu.preimage (h a)

private theorem proj : Continuous Space.base :=
  along fun _ ↦ continuous_id

private def window (x : Base) (a : Index) : Set Space :=
  {z | z.base ∈ (marks \ {x})ᶜ ∧ canon x z.label = a}

private theorem window_open (x : Base) (a : Index) : IsOpen (window x a) := by
  refine op.mpr fun b ↦ ?_
  have he : chart b ⁻¹' window x a =
      if canon x b = a then (marks \ {x})ᶜ else ∅ := by
    ext y
    change (y ∈ (marks \ {x})ᶜ ∧ canon x (canon y b) = a) ↔ _
    by_cases hy : y ∈ (marks \ {x})ᶜ
    · have h : canon x (canon y b) = canon x b := by
        by_cases eq : y = x
        · rw [eq, idem]
        rw [free (fun hm ↦ hy ⟨hm, eq⟩)]
      split_ifs <;> simp_all
    split_ifs <;> simp [hy]
  rw [he]
  split_ifs
  · exact (fin.sdiff (t := {x})).isClosed.isOpen_compl
  exact isOpen_empty

private theorem window_mem (z : Space) : z ∈ window z.base z.label :=
  ⟨by simp, z.fixed⟩

instance : T2Space Space := by
  constructor
  intro z w h
  by_cases e : z.base = w.base
  · refine ⟨_, _, window_open _ _, window_open _ _, window_mem z, window_mem w,
      disjoint_left.mpr fun y h1 h2 ↦ h (Space.ext e ?_)⟩
    exact h1.2.symm.trans (e.symm ▸ h2.2)
  obtain ⟨U, V, hu, hv, hz, hw, hd⟩ := t2_separation e
  exact ⟨_, _, hu.preimage proj, hv.preimage proj, hz, hw, hd.preimage _⟩

private theorem free_open (P : Index → Prop) :
    IsOpen {z : Space | z.base ∉ marks ∧ P z.label} := by
  classical
  refine op.mpr fun b ↦ ?_
  have he : chart b ⁻¹' {z : Space | z.base ∉ marks ∧ P z.label} =
      if P b then marksᶜ else ∅ := by
    ext y
    change (y ∉ marks ∧ P (canon y b)) ↔ _
    by_cases hy : y ∈ marks
    · split_ifs <;> simp [hy]
    rw [free hy]
    split_ifs <;> simp_all
  rw [he]
  split_ifs
  · exact fin.isClosed.isOpen_compl
  exact isOpen_empty

private theorem const_of_proj (f : Base → Space) (hf : Continuous f)
    (x : Base) (h : ∀ y, (f y).base = x) : ∃ z, ∀ y, f y = z := by
  have h0 : IsOpen {y | f y = f top} := by
    have he : {y | f y = f top} = f ⁻¹' window (f top).base (f top).label := by
      ext y
      constructor
      · intro hy
        change f y = f top at hy
        rw [mem_preimage, hy]
        exact window_mem _
      intro hy
      have eq := (h y).trans (h top).symm
      have hl : canon (f top).base (f y).label = (f top).label := hy.2
      rw [← eq, (f y).fixed] at hl
      exact Space.ext eq hl
    rw [he]
    exact (window_open _ _).preimage hf
  have hc : IsClopen {y | f y = f top} := ⟨isClosed_eq hf continuous_const, h0⟩
  rcases preconnectedSpace_iff_clopen.mp Kannan.connected _ hc with he | he
  · exact absurd he <| ne_empty_iff_nonempty.mpr ⟨top, rfl⟩
  exact ⟨f top, fun y ↦ show y ∈ {y | f y = f top} by rw [he]; trivial⟩

private theorem dense_free : Dense (marksᶜ) := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  cases x with
  | top => exact ⟨_, hx, by simp [marks]⟩
  | bot => exact ⟨_, hx, by simp [marks]⟩
  | pt i s =>
    obtain ⟨d, hd⟩ := ((Kannan.open_iff.mp hu).tree i s hx).exists
    exact ⟨_, hd, by simp [marks]⟩

private theorem copy_of_proj (f : Base → Space) (hf : Continuous f)
    (h : ∀ x, (f x).base = x) : ∃ b, ∀ x, f x = chart b x := by
  have ho (P : Index → Prop) : IsOpen {x | x ∉ marks ∧ P (f x).label} := by
    simpa only [preimage_ofPred_eq, h] using (free_open P).preimage hf
  refine ⟨(f top).label, fun x ↦ closure_minimal (s := marksᶜ) ?_
    (isClosed_eq hf (cont (f top).label)) (dense_free x)⟩
  intro x hx
  let a := (f x).label
  let U : Set Base := {y | y ∉ marks ∧ (f y).label = a}
  have hu : IsOpen U := ho (· = a)
  have hcl {z : Base} (hz : z ∉ marks) (hc : z ∈ closure U) : (f z).label = a := by
    by_contra hn
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (ho (· ≠ a)) ⟨hz, hn⟩
    exact hw.2 hw'.2
  obtain ⟨i, _, hi⟩ := Kannan.odd_meets hu ⟨x, hx, rfl⟩
  have hr : ∀ j, ∃ y, pt j y ∈ U := by
    refine Kannan.all_layers hu hi ?_
    intro k hk hne l hl
    have ht : Kannan.TreeOpen k (pt k ⁻¹' U) :=
      fun _ hm ↦ (Kannan.open_iff.mp hu).tree _ _ hm
    obtain ⟨y, hy, hc⟩ := Kannan.hit_even hk hl ht hne (pt l [])
    have hy' : y ≠ [] := fun e ↦ hy (congrArg (pt l) e)
    have hn : pt l y ∉ marks := by simp [marks, hy']
    exact ⟨y, hn, hcl hn (closure_mono (image_preimage_subset _ _) hc)⟩
  have he : (f top).label = a := hcl (by simp [marks]) (Kannan.ends hr).1
  exact Space.ext (h x) (by change a = canon x _; rw [free hx, he])

private theorem classify (f : Base → Space) (hf : Continuous f) :
    (∃ b, ∀ x, f x = chart b x) ∨ (∃ z, ∀ x, f x = z) := by
  rcases Kannan.rigid _ (proj.comp hf) with he | ⟨x, hx⟩
  · exact .inl (copy_of_proj f hf fun x ↦ congrFun he x)
  exact .inr (const_of_proj f hf x hx)

private def Adj (a b : Index) : Prop := a.1 = b.1 ∨ a.2 = b.2

private theorem share {a b : Index} (h : Adj a b) :
    ∃ x y, x ≠ y ∧ chart a x = chart b x ∧ chart a y = chart b y := by
  rcases h with h | h
  · exact ⟨pt 0 [], pt 1 [], by simp, by simp [chart_eq, canon, h], by simp [chart_eq, canon, h]⟩
  exact ⟨pt 2 [], pt 3 [], by simp, by simp [chart_eq, canon, h], by simp [chart_eq, canon, h]⟩

private theorem global (f : Space → Space) (hf : Continuous f) :
    (∃ F : Index → Index, ∀ a x, f (chart a x) = chart (F a) x) ∨
    (∃ z, ∀ y, f y = z) := by
  let P (a : Index) := ∃ b, ∀ x, f (chart a x) = chart b x
  have cases' (a) : P a ∨ ∃ z, ∀ x, f (chart a x) = z :=
    classify _ (hf.comp (cont a))
  by_cases h : ∃ a, P a
  · obtain ⟨a, ha⟩ := h
    have step (u v : Index) (hu : P u) (he : Adj u v) : P v := by
      rcases cases' v with hv | ⟨z, hz⟩
      · exact hv
      obtain ⟨b, hb⟩ := hu
      obtain ⟨x, y, hxy, hx, hy⟩ := share he
      have : chart b x = chart b y := by rw [← hb, ← hb, hx, hy, hz, hz]
      exact absurd (congrArg Space.base this) hxy
    have hall (v : Index) : P v :=
      step (a.1, v.2) v (step a _ ha (.inl rfl)) (.inr rfl)
    choose F hF using hall
    exact .inl ⟨F, hF⟩
  push Not at h
  choose Z hZ using fun a ↦ (cases' a).resolve_left (h a)
  have step (a b : Index) (hab : Adj a b) : Z a = Z b := by
    obtain ⟨x, _, _, he, _⟩ := share hab
    rw [← hZ a x, ← hZ b x, he]
  refine .inr ⟨Z 0, fun z ↦ ?_⟩
  calc
    f z = Z z.label := by rw [← hZ z.label z.base, chart_self]
    _ = Z (z.label.1, 0) := step _ _ (.inl rfl)
    _ = Z 0 := step _ _ (.inr rfl)

/-- A common integral scaling followed by a translation. -/
def affine (k : ℤ) (c a : Index) : Index :=
  (a.1 * k + c.1, a.2 * k + c.2)

private theorem arithmetic (F : Index → Index)
    (h₁ : ∀ a b : Index, a.1 = b.1 → (F a).1 = (F b).1)
    (h₂ : ∀ a b : Index, a.2 = b.2 → (F a).2 = (F b).2)
    (h₃ : ∀ a b : Index, a.1 + a.2 = b.1 + b.2 → (F a).1 + (F a).2 = (F b).1 + (F b).2) :
    ∃ k c, F = affine k c := by
  let u (x : ℤ) := (F (x, 0)).1
  let v (y : ℤ) := (F (0, y)).2
  have e (x y : ℤ) : F (x, y) = (u x, v y) :=
    Prod.ext (h₁ _ (x, 0) rfl) (h₂ _ (0, y) rfl)
  have eq (x y : ℤ) : u x + v y = u (x + y) + v 0 := by
    simpa only [e] using h₃ (x, y) (x + y, 0) (by simp)
  have eq' (y : ℤ) : u 0 + v y = u y + v 0 := by simpa using eq 0 y
  let A : ℤ →+ ℤ :=
    { toFun := fun x ↦ u x - u 0
      map_zero' := sub_self _
      map_add' := fun x y ↦ by linarith [eq x y, eq' y] }
  have ha (x : ℤ) : u x - u 0 = x * A 1 := by
    change A x = _
    simpa only [zsmul_eq_mul, Int.cast_id, mul_one] using A.map_zsmul x (1 : ℤ)
  refine ⟨A 1, (u 0, v 0), ?_⟩
  funext ⟨x, y⟩
  rw [e]
  exact Prod.ext (by simp only [affine]; linarith [ha x])
    (by simp only [affine]; linarith [ha y, eq' y])

/-- Act by the given affine map on the grid of copies. -/
def act (k : ℤ) (c : Index) (z : Space) : Space := chart (affine k c z.label) z.base

/-- The affine maps respect all six identifications. -/
theorem act_chart (k : ℤ) (c a : Index) (x : Base) :
    act k c (chart a x) = chart (affine k c a) x := by
  change chart (affine k c (canon x a)) x = chart (affine k c a) x
  rw [chart_eq]
  unfold canon
  split_ifs <;> simp [affine]
  ring

/-- The maps induced by affine index maps are continuous. -/
theorem act_continuous (k : ℤ) (c : Index) : Continuous (act k c) := by
  refine along fun a ↦ ?_
  have e : act k c ∘ chart a = chart (affine k c a) := funext (act_chart k c a)
  rw [e]
  exact cont _

/-- Every continuous self-map is a constant or is induced by an affine index map. -/
theorem classify_maps (f : Space → Space) (hf : Continuous f) :
    (∃ z, ∀ y, f y = z) ∨ (∃ k c, f = act k c) := by
  rcases global f hf with ⟨F, hF⟩ | h
  · right
    have step (a b : Index) (x : Base) (he : canon x a = canon x b) :
        canon x (F a) = canon x (F b) := by
      rw [← chart_eq, ← hF, ← hF, chart_eq.mpr he]
    have h₁ (a b : Index) (h : a.1 = b.1) : (F a).1 = (F b).1 := by
      simpa [canon] using step a b (pt 0 []) (by simp [canon, h])
    have h₂ (a b : Index) (h : a.2 = b.2) : (F a).2 = (F b).2 := by
      simpa [canon] using step a b (pt 2 []) (by simp [canon, h])
    have h₃ (a b : Index) (h : a.1 + a.2 = b.1 + b.2) :
        (F a).1 + (F a).2 = (F b).1 + (F b).2 := by
      simpa [canon] using step a b (pt 4 []) (by simp [canon, h])
    obtain ⟨k, c, rfl⟩ := arithmetic F h₁ h₂ h₃
    refine ⟨k, c, funext fun z ↦ ?_⟩
    exact (congrArg f (chart_self z)).symm.trans (hF z.label z.base)
  exact .inl h

/-- Characterisation of continuous self-maps of the grid. -/
theorem continuous_iff (f : Space → Space) :
    Continuous f ↔ (∃ z, ∀ y, f y = z) ∨ (∃ k c, f = act k c) := by
  refine ⟨classify_maps f, ?_⟩
  rintro (⟨z, hz⟩ | ⟨k, c, rfl⟩)
  · rw [show f = fun _ ↦ z from funext hz]
    exact continuous_const
  exact act_continuous _ _

/-- The integer parameters together with the constants suffice to enumerate all self-maps. -/
theorem countableMaps : CountableEndomorphisms Space := by
  let decode : Space ⊕ (ℤ × Index) → Space → Space :=
    Sum.elim (fun z _ ↦ z) (fun p ↦ act p.1 p.2)
  have exists_code (f : C(Space, Space)) : ∃ p, (f : Space → Space) = decode p := by
    rcases classify_maps _ f.continuous with ⟨z, hz⟩ | ⟨k, c, h⟩
    · exact ⟨.inl z, funext hz⟩
    exact ⟨.inr (k, c), h⟩
  choose encode h using exists_code
  refine ⟨Function.Injective.countable (f := encode) fun f g he ↦ DFunLike.coe_injective ?_⟩
  rw [h f, h g, he]

/-- Subtracting a translation recovers the original point. -/
theorem shift_cancel (k : ℤ) (z : Space) :
    act 1 (-k, 0) (act 1 (k, 0) z) = z := by
  conv_lhs => rw [← chart_self z, act_chart, act_chart]
  simpa [affine] using chart_self z

/-- Unit translation on the first grid coordinate. -/
def shift : Space ≃ₜ Space where
  toFun := act 1 (1, 0)
  invFun := act 1 (-1, 0)
  left_inv := shift_cancel 1
  right_inv := fun z ↦ by simpa using shift_cancel (-1) z
  continuous_toFun := act_continuous _ _
  continuous_invFun := act_continuous _ _

/-- The orbit of a point at the upper end witnesses infinite order. -/
theorem not_torsion : ¬ TorsionHomeomorphismGroup Space := by
  have he (n : ℕ) : (shift : Space → Space)^[n] (chart 0 top) = chart (n, 0) top := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih]
      change act 1 (1, 0) (chart (n, 0) top) = _
      rw [act_chart]
      simp [affine]
  intro h
  obtain ⟨n, hn, eq⟩ := h.out shift
  have hh := he n
  rw [eq, id_eq] at hh
  simp only [chart_eq, canon, reduceCtorEq, or_self, ↓reduceIte] at hh
  have hn' : (0 : ℤ) = (n : ℤ) := congrArg Prod.fst hh
  omega

end TopologyByExample.KannanGrid

end

end _Consolidated_005
