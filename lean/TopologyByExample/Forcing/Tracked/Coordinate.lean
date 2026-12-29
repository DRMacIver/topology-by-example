/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Paint
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A simultaneous choice of all coordinates at a single height

The chosen colour on the puncture is replaced by the actual decision of
the path on the exceptional fibre. The points at which a colour is
required, including the sparse set after removal of the node itself,
all lie outside this fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a g B s x y f F D : ZFSet.{u}}

/-- The coordinate reads actual marks on its own fibre and meets the three
colouring conditions on the punctured projection. -/
def Coordinate (V : Set ZFSet.{u}) [TransitiveModel V] (g a B s f : ZFSet.{u}) : Prop :=
  (∀ x ∈ paths V, restrict x a = s → apply f x = apply x a) ∧ Paints V g a B s f

/-- A bound on the possible values of one coordinate. -/
def colours (V : Set ZFSet.{u}) [TransitiveModel V] :=
  funsIn V (paths V) labels

theorem colours_mem : colours V ∈ V := funsIn_mem paths_mem labels_mem

theorem exists_coordinate_with (hg : Guesses V g) (ha : a ∈ aleph1In V)
    (h : Splits V H a) (hl : Lines V H a) (hs : s ∈ nodes V a)
    (hD : D ∈ V) (hd : D ⊆ nodes V a) (hsp : Sparse V D) :
    ∃ f ∈ colours V, Coordinate V g a (base V H a) s f ∧
      DistributesAt (base V H a) s (D \ {s}) f := by
  have hm := trans aleph1In_mem ha
  have hsm := (nodes_path hs).mem
  obtain ⟨u, hu, hfn, ⟨hloc, hcol, hsplit⟩, hD'⟩ :=
    exists_paint_with hg ha h hl hs hD hd hsp
  obtain ⟨f, hf, hf', he⟩ := exists_selector_of_definable (paths_mem (V := V)) labels_mem
    (P := fun x i ↦ (restrict x a = s → i = apply x a) ∧ (restrict x a ≠ s → i = apply u x))
    (by zfdef) fun x hx ↦ by
      by_cases h' : restrict x a = s
      · exact ⟨_, (mem_paths.mp hx).value a, fun _ ↦ rfl, fun e ↦ (e h').elim⟩
      exact ⟨_, ZFSet.mem_insert_of_mem _ (apply_mem_codomain hfn hx),
        fun e ↦ (h' e).elim, fun _ ↦ rfl⟩
  have hs' := mem_paths.mpr (nodes_path hs)
  refine ⟨_, (mem_funsIn paths_mem labels_mem).mpr ⟨hf, hf'⟩,
    ⟨fun x hx ↦ (he x hx).1, ?_, ?_, ?_⟩, ?_⟩
  · intro x hx hn
    obtain ⟨B, hB, hxb, hloc'⟩ := hloc x hx hn
    have hne : restrict x a ≠ restrict s a := by rwa [nodes_full hs]
    have ho := isOrdinal_aleph1In.mem ha
    obtain ⟨C, hc, hxc, hsc⟩ := h.separate hm ho hx hs' hne
    refine ⟨_, base_inter h.mem hm hB hc, ZFSet.mem_inter.mpr ⟨hxb, hxc⟩, fun y hy ↦ ?_⟩
    obtain ⟨hyb, hyc⟩ := ZFSet.mem_inter.mp hy
    have hyp := base_sub hB hyb
    have hys : restrict y a ≠ s := fun eq ↦
      hsc (h.agree hm ho hyp hs' (eq.trans (nodes_full hs).symm) hc hyc)
    rw [(he y hyp).2 hys, (he x hx).2 hn, hloc' y hyb]
  · intro i hi
    obtain ⟨B, hb, hsb, hh⟩ := hcol i hi
    refine ⟨B, hb, hsb, fun x hx hw hxb ↦ ?_⟩
    have hn : restrict x a ≠ s := by rw [nodes_full (hw.node ha hs hi)]; exact hw.ne hs
    exact ((he x hx).2 hn).trans (hh x hx hw hxb)
  · intro c hc hnear A hA hsA i hi
    obtain ⟨x, hx, hxa, heq⟩ := hsplit c hc hnear A hA hsA i hi
    have hc' := mem_aleph1_trans hc (isLimitOrdinal_aleph1In.2.2 a ha)
    have hca := ((isOrdinal_aleph1In.mem hc').subset_iff_eq_or_mem
      (isOrdinal_aleph1In.mem ha)).mpr (ZFSet.mem_insert_iff.mp hc)
    obtain ⟨hp, hn⟩ := mem_ends.mp ((hg.entry hc').2.1 hx)
    have hxs : restrict x a ≠ s := by
      rw [hp.full (fun _ hz ↦ hca (hg.frozen c hc' x hx hz))]
      exact fun e ↦ hn (e.symm ▸ (mem_branches.mp (mem_nodes.mp hs).1).2)
    exact ⟨x, hx, hxa, ((he x (mem_paths.mpr hp)).2 hxs).trans heq⟩
  · intro hn A hA hsA i hi
    obtain ⟨x, hx, hxa, heq⟩ := hD' hn A hA hsA i hi
    obtain ⟨hxD, hxs⟩ := ZFSet.mem_sdiff.mp hx
    have hne : restrict x a ≠ s :=
      fun e ↦ hxs (ZFSet.mem_singleton.mpr ((nodes_full (hd hxD)).symm.trans e))
    exact ⟨x, hx, hxa, ((he x (base_sub hA hxa)).2 hne).trans heq⟩

theorem exists_coordinate (hg : Guesses V g) (ha : a ∈ aleph1In V)
    (h : Splits V H a) (hl : Lines V H a) (hs : s ∈ nodes V a) :
    ∃ f ∈ colours V, Coordinate V g a (base V H a) s f := by
  obtain ⟨f, hf, he, -⟩ := exists_coordinate_with hg ha h hl hs
    (empty_mem _) (ZFSet.empty_subset _) sparse_empty
  exact ⟨f, hf, he⟩

/-- A set containing every table of coordinates at a single level. -/
def tables (V : Set ZFSet.{u}) [TransitiveModel V] :=
  powersetIn V (ZFSet.prod (branches V) (colours V))

theorem tables_mem : tables V ∈ V :=
  powersetIn_mem (prod_mem branches_mem colours_mem)

theorem tables_empty : ∅ ∈ tables V :=
  (mem_powersetIn (prod_mem branches_mem colours_mem)).mpr
    ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

theorem exists_table_with (hg : Guesses V g) (ha : a ∈ aleph1In V)
    (h : Splits V H a) (hl : Lines V H a)
    (hD : D ∈ V) (hd : D ⊆ nodes V a) (hsp : Sparse V D) :
    ∃ F ∈ tables V, ∀ s ∈ nodes V a, Coordinate V g a (base V H a) s (apply F s) ∧
      DistributesAt (base V H a) s (D \ {s}) (apply F s) ∧
      ∀ x ∈ paths V, apply (apply F s) x ∈ labels := by
  have hm := trans aleph1In_mem ha
  have hK := paths_mem (V := V)
  have hR := branches_mem (V := V)
  have hB := base_mem h.mem hm
  have h0 := empty_mem V
  have hw := omega_mem (M := V)
  have hgm := hg.mem
  obtain ⟨F, hF, hf, hh⟩ := exists_selector_of_definable (nodes_mem hm) colours_mem
    (P := fun s f ↦ Coordinate V g a (base V H a) s f ∧
      DistributesAt (base V H a) s (D \ {s}) f)
    (by
      unfold DistributesAt Coordinate Paints Wing Segment mark
      simp only [ZFSet.mem_sdiff, ZFSet.mem_singleton, and_assoc]
      zfdef)
    fun _ hs ↦ exists_coordinate_with hg ha h hl hs hD hd hsp
  refine ⟨F, (mem_powersetIn (prod_mem branches_mem colours_mem)).mpr ⟨hF, ?_⟩,
    fun s hs ↦ ⟨(hh s hs).1, (hh s hs).2, fun _ hx ↦ ?_⟩⟩
  swap
  · exact apply_mem_codomain
      ((mem_funsIn paths_mem labels_mem).mp (apply_mem_codomain hf hs)).2 hx
  intro z hz
  obtain ⟨p, hp, f, hf, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨(mem_nodes.mp hp).1, hf⟩

theorem exists_table (hg : Guesses V g) (ha : a ∈ aleph1In V)
    (h : Splits V H a) (hl : Lines V H a) :
    ∃ F ∈ tables V, ∀ s ∈ nodes V a, Coordinate V g a (base V H a) s (apply F s) := by
  obtain ⟨F, hF, hf⟩ := exists_table_with hg ha h hl
    (empty_mem _) (ZFSet.empty_subset _) sparse_empty
  exact ⟨F, hF, fun s hs ↦ (hf s hs).1⟩

end TopologyByExample.Forcing.Tracked
