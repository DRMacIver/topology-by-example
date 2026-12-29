/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.Traces
import TopologyByExample.Forcing.Tracked.Good
import TopologyByExample.Forcing.Tracked.PathCompact

/-!
# Old points in every nonempty basic set

At a successor stage a live projection and its next value have an old
representative, obtained by adjoining at most one mark. At a frozen
projection, the earlier topology still supplies a local base. Thus the
density argument works for any choice of the new off-node values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y s i A B C D : ZFSet.{u}}

private theorem old_point (ho : aleph1In W = aleph1In V) (ha : a ∈ aleph1In W)
    (hx : x ∈ paths W) (hs : restrict x a ∈ nodes W a) :
    ∃ y ∈ paths V, restrict y a = restrict x a ∧ apply y a = apply x a := by
  have hp := (nodes_eq ho a) ▸ hs
  by_cases he : apply x a = ∅
  · exact ⟨_, mem_paths.mpr (nodes_path hp), nodes_full hp,
      (apply_eq_empty_of_notMem_dom (fresh hp)).trans he.symm⟩
  exact ⟨_, mem_paths.mpr (mark_path hp (ho ▸ ha) ((mem_paths.mp hx).value a) he),
    mark_initial hp, mark_value hp⟩

/-- Every nonempty basic set meets the old paths, even at intermediate heights. -/
theorem dense_paths (hsub : V ⊆ W) (ho : aleph1In W = aleph1In V)
    (h : Splits W F a) (ha : a ∈ W) (hao : ZFSet.IsOrdinal a) (hs : a ⊆ aleph1In W)
    (hA : A ∈ base W F a) (hx : x ∈ A) : ∃ y ∈ paths V, y ∈ A := by
  let P (b : ZFSet.{u}) := ∀ U ∈ base W F b, x ∈ U → ∃ y ∈ paths V, y ∈ U
  have h0 := ZFSet.empty_subset a
  have hk := paths_sub hsub ho
  refine climb (P := P) ZFSet.isOrdinal_empty hao h0 ?_ ?_ ?_ A hA hx
  · intro U hu hxu
    have hy := mem_paths.mpr (mem_branches.mp (empty_branch (V := V))).1
    exact ⟨_, hy, (h.sub h0).agree (empty_mem W) ZFSet.isOrdinal_empty (base_sub hu hxu)
      (hk hy) (restrict_eq_of_values (mem_paths.mp (base_sub hu hxu))
        (mem_paths.mp (hk hy)) (fun _ hz ↦ (ZFSet.notMem_empty _ hz).elim)) hu hxu⟩
  · intro b hb _ ih U hu hxu
    have hb' : insert b b ⊆ a := fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
      (fun he ↦ he ▸ hb) (fun he ↦ hao.isTransitive.mem_trans he hb)
    have hm := trans ha hb
    obtain ⟨B, hB, hxb, E, -, -, hd⟩ := (h.sub hb').one_step hm hu hxu
    by_cases he : restrict x b ∈ nodes W b
    · obtain ⟨y, hy, hr, hv⟩ := old_point ho (hs hb) (base_sub hu hxu) he
      have hyb := (h.sub (hao.subset_of_mem hb)).agree hm (hao.mem hb)
        (base_sub hu hxu) (hk hy) hr.symm hB hxb
      exact ⟨y, hy, hd y hyb fun _ i _ ↦ by rw [h.on_node b hb _ he y (hk hy) hr, hv]⟩
    obtain ⟨y, hy, hyb⟩ := ih B hB hxb
    exact ⟨y, hy, hd y hyb fun hz ↦ (he hz).elim⟩
  · intro b hb hl _ ih U hu hxu
    have hm : b ∈ W := by
      rcases (hl.1.subset_iff_eq_or_mem hao).mp hb with rfl | he
      · exact ha
      exact trans ha he
    obtain ⟨c, hc, he⟩ := base_limit h.mem hm hl hu
    exact ih c hc (ZFSet.empty_subset _) U he hxu

/-- Inclusion of clopen sets can be tested on their old points. -/
theorem Agrees.mono (g : Agrees V W H F a)
    (h : Splits W F a) (ho : ZFSet.IsOrdinal a) (hs : a ⊆ aleph1In W)
    (hA : A ∈ base W F a) (hB : B ∈ base W F a)
    (he : A ∩ paths V ⊆ B ∩ paths V) : A ⊆ B := by
  intro x hx
  by_contra hn
  have hm := g.sub g.stage
  obtain ⟨C, hc, hxc, hc'⟩ := base_compl h.mem hm hB (base_sub hA hx) hn
  obtain ⟨y, hy, hy'⟩ := dense_paths g.sub g.ord h hm ho hs (base_inter h.mem hm hA hc)
    (ZFSet.mem_inter.mpr ⟨hx, hxc⟩)
  have hym := ZFSet.mem_inter.mp hy'
  exact hc' y hym.2 (ZFSet.mem_inter.mp (he (ZFSet.mem_inter.mpr ⟨hym.1, hy⟩))).1

/-- A ground family of closed sets whose lifts are neighbourhoods of a new
point has a common old point in each of its basic neighbourhoods. -/
theorem Agrees.realise (g : Agrees V W H F a) (h0 : Splits V H (aleph1In V))
    (h : Splits W F a) (ho : ZFSet.IsOrdinal a) (hs : a ⊆ aleph1In W)
    (hA : A ∈ base W F a) (hx : x ∈ A) (hD : D ∈ V) (hc : ∀ C ∈ D, (space V H).Closed C)
    (hl : ∀ C ∈ D, ∃ B ∈ base W F a, x ∈ B ∧ B ∩ paths V ⊆ C) :
    ∃ y ∈ paths V, y ∈ A ∧ ∀ C ∈ D, y ∈ C := by
  have hm := g.sub g.stage
  have hv : a ⊆ aleph1In V := g.ord ▸ hs
  have hu := base_mono g.old g.stage aleph1In_mem hv (g.basic hA)
  have step (S : Set ZFSet.{u}) (hf : S.Finite)
      (he : ∀ C ∈ S, C ∈ insert (A ∩ paths V) D) :
      ∃ B ∈ base W F a, x ∈ B ∧ ∀ C ∈ S, B ∩ paths V ⊆ C := by
    induction S, hf using Set.Finite.induction_on with
    | empty => exact ⟨A, hA, hx, fun _ h' ↦ h'.elim⟩
    | @insert C S _ _ ih =>
      obtain ⟨B, hb, hxb, he'⟩ := ih fun _ h' ↦ he _ (.inr h')
      have lift : ∃ U ∈ base W F a, x ∈ U ∧ U ∩ paths V ⊆ C := by
        rcases ZFSet.mem_insert_iff.mp (he C (.inl rfl)) with rfl | hC
        · exact ⟨A, hA, hx, subset_rfl⟩
        exact hl C hC
      obtain ⟨U, hu', hxu, hus⟩ := lift
      refine ⟨_, base_inter h.mem hm hb hu', ZFSet.mem_inter.mpr ⟨hxb, hxu⟩, ?_⟩
      intro E hE y hy
      obtain ⟨hbu, hy'⟩ := ZFSet.mem_inter.mp hy
      rcases hE with rfl | hE
      · exact hus (ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hbu).2, hy'⟩)
      exact he' E hE (ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hbu).1, hy'⟩)
  have hU := trans (base_mem g.old aleph1In_mem) hu
  obtain ⟨y, hy, h'⟩ := h0.compact _ (insert_mem hU hD) (fun C hC ↦ by
    rcases ZFSet.mem_insert_iff.mp hC with rfl | hC
    · exact (h0.clopen hu).1
    exact hc C hC) fun E _ he hf ↦ by
      obtain ⟨B, hb, hxb, hb'⟩ := step _ hf.finite fun _ h' ↦ he h'
      obtain ⟨z, hz, hzb⟩ := dense_paths g.sub g.ord h hm ho hs hb hxb
      exact ⟨z, hz, fun C hC ↦ hb' C hC (ZFSet.mem_inter.mpr ⟨hzb, hz⟩)⟩
  exact ⟨_, hy, (ZFSet.mem_inter.mp (h' _ (ZFSet.mem_insert _ _))).1,
    fun C hC ↦ h' C (ZFSet.mem_insert_of_mem _ hC)⟩

end TopologyByExample.Forcing.Tracked
