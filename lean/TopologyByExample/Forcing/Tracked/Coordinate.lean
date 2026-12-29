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
the path on the exceptional fibre. This changes neither the instructions
for single-mark extensions nor those for the guessed sets of terminals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a g B s x y f F : ZFSet.{u}}

/-- The coordinate reads actual marks on its own fibre and meets the three
colouring conditions on the punctured projection. -/
def Coordinate (V : Set ZFSet.{u}) [TransitiveModel V] (g a B s f : ZFSet.{u}) : Prop :=
  (∀ x ∈ paths V, restrict x a = s → apply f x = apply x a) ∧ Paints V g a B s f

/-- A bound on the possible values of one coordinate. -/
def colours (V : Set ZFSet.{u}) [TransitiveModel V] :=
  funsIn V (paths V) labels

theorem colours_mem : colours V ∈ V := funsIn_mem paths_mem labels_mem

theorem exists_coordinate (hg : Guesses V g) (ha : a ∈ aleph1In V)
    (h : Splits V H a) (hl : Lines V H a) (hs : s ∈ nodes V a) :
    ∃ f ∈ colours V, Coordinate V g a (base V H a) s f := by
  have hm := trans aleph1In_mem ha
  have hsm := (nodes_path hs).mem
  obtain ⟨u, hu, hfn, hloc, hcol, hsplit⟩ := exists_paint hg ha h hl hs
  obtain ⟨f, hf, hf', he⟩ := exists_selector_of_definable (paths_mem (V := V)) labels_mem
    (P := fun x i ↦ (restrict x a = s → i = apply x a) ∧ (restrict x a ≠ s → i = apply u x))
    (by zfdef) fun x hx ↦ by
      by_cases h' : restrict x a = s
      · exact ⟨_, (mem_paths.mp hx).value a, fun _ ↦ rfl, fun e ↦ (e h').elim⟩
      exact ⟨_, ZFSet.mem_insert_of_mem _ (apply_mem_codomain hfn hx),
        fun e ↦ (h' e).elim, fun _ ↦ rfl⟩
  have hs' := mem_paths.mpr (nodes_path hs)
  refine ⟨_, (mem_funsIn paths_mem labels_mem).mpr ⟨hf, hf'⟩, fun x hx ↦ (he x hx).1, ?_, ?_, ?_⟩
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

/-- A set containing every table of coordinates at a single level. -/
def tables (V : Set ZFSet.{u}) [TransitiveModel V] :=
  powersetIn V (ZFSet.prod (branches V) (colours V))

theorem tables_mem : tables V ∈ V :=
  powersetIn_mem (prod_mem branches_mem colours_mem)

theorem tables_empty : ∅ ∈ tables V :=
  (mem_powersetIn (prod_mem branches_mem colours_mem)).mpr
    ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

theorem exists_table (hg : Guesses V g) (ha : a ∈ aleph1In V)
    (h : Splits V H a) (hl : Lines V H a) :
    ∃ F ∈ tables V, ∀ s ∈ nodes V a, Coordinate V g a (base V H a) s (apply F s) := by
  have hm := trans aleph1In_mem ha
  have hK := paths_mem (V := V)
  have hR := branches_mem (V := V)
  have hB := base_mem h.mem hm
  have h0 := empty_mem V
  have hw := omega_mem (M := V)
  have hgm := hg.mem
  obtain ⟨F, hF, hf, hh⟩ := exists_selector_of_definable (nodes_mem hm) colours_mem
    (P := Coordinate V g a (base V H a))
    (by unfold Coordinate Paints Wing Segment mark; zfdef)
    fun _ hs ↦ exists_coordinate hg ha h hl hs
  refine ⟨F, (mem_powersetIn (prod_mem branches_mem colours_mem)).mpr ⟨hF, ?_⟩, hh⟩
  intro z hz
  obtain ⟨p, hp, f, hf, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨(mem_nodes.mp hp).1, hf⟩

end TopologyByExample.Forcing.Tracked
