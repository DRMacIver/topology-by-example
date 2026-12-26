/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.MovingOffProp
import TopologyByExample.OpenProblems.Resolved.BanachMazurTree
import Mathlib.Topology.CompactOpen

/-!
# The Moving-Off Property does not characterize Baire function spaces

There is a zero-dimensional Hausdorff space `X` with the Moving-Off Property such that `C(X, ℝ)`
with the compact-open topology is not a Baire space. So the conjecture of G. Gruenhage and
D. K. Ma, that these two properties are equivalent for Tychonoff spaces, fails. The space is `Pt`,
see `MovingSpace`; the function space is not a Baire space since the
first player wins the Banach–Mazur game. The player keeps `h p < 1 / 3` and chooses a branch of the
tree along which `h (star t) > 2 / 3`; the ordinals on this branch record from where on `h > 1 / 2`
on the rays of the fans.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MovingOffBaire

open MovingSpace PearlTopologyProceedings2

/-- The positions of the game. -/
private structure Pos where
  node : Node
  G : Set C(Pt, ℝ)
  isOpen : IsOpen G
  nonempty : G.Nonempty
  lt : ∀ h ∈ G, h .p < 1 / 3
  gt : ∀ h ∈ G, ∀ s, s <:+ node → 2 / 3 < h (.star s)

/-- The moves of the game. -/
private def Move (P Q : Pos) : Prop :=
  ∃ x : OmegaOne × ℕ, Q.node = x :: P.node ∧ ∀ h ∈ Q.G, ∀ s, s <:+ P.node →
    ∀ m ≤ P.node.length, ∀ ξ, x.1 < ξ → 1 / 2 < h (.pt s m ξ)

open Classical in
/-- A function changed on one fan. -/
private noncomputable def modify (g : C(Pt, ℝ)) (t : Node) : C(Pt, ℝ) :=
  ⟨(fan t).piecewise (fun x ↦ g x + (1 - g (.star t))) g,
    Continuous.piecewise (by simp [(small_fan t).isClopen.frontier_eq])
      (g.continuous.add continuous_const) g.continuous⟩

open Classical in
private theorem modify_of_notMem (g : C(Pt, ℝ)) {t : Node} {x : Pt} (h : x ∉ fan t) :
    modify g t x = g x :=
  piecewise_eq_of_notMem (fan t) (fun x ↦ g x + (1 - g (.star t))) g h

open Classical in
private theorem modify_star (g : C(Pt, ℝ)) (t : Node) : modify g t (.star t) = 1 := by
  have ht : Pt.star t ∈ fan t := .inl rfl
  have h : modify g t (.star t) = g (.star t) + (1 - g (.star t)) :=
    piecewise_eq_of_mem (fan t) (fun x ↦ g x + (1 - g (.star t))) g ht
  rw [h]
  ring

private theorem tendsto_modify (g : C(Pt, ℝ)) (β : OmegaOne) (t : Node) :
    Tendsto (fun a : ℕ ↦ modify g ((β, a) :: t)) atTop (𝓝 g) := by
  rw [ContinuousMap.tendsto_nhds_compactOpen]
  intro K hK U _ hKU
  have h1 : {a : ℕ | (β, a) :: t ∈ nodes K}.Finite :=
    (finite_nodes hK).preimage fun a _ b _ h ↦ by simpa using h
  filter_upwards [Nat.cofinite_eq_atTop ▸ h1.compl_mem_cofinite] with a ha x hx
  rw [modify_of_notMem g fun h ↦ ha ?_]
  · exact hKU hx
  · rcases h with rfl | ⟨m, ξ, rfl⟩
    · exact .inl hx
    · exact .inr ⟨m, ξ, hx⟩

private theorem exists_move (P : Pos) (H : Set C(Pt, ℝ)) (hH : IsOpen H) (hne : H.Nonempty)
    (hHG : H ⊆ P.G) : ∃ Q, Move P Q ∧ Q.G ⊆ H := by
  obtain ⟨g, hg⟩ := hne
  have hU : IsOpen (g ⁻¹' Ioi (1 / 2)) := isOpen_Ioi.preimage g.continuous
  have hS : {s | s <:+ P.node}.Finite := by
    refine P.node.tails.finite_toSet.subset fun s hs ↦ ?_
    exact (List.mem_tails _ _).2 hs
  have hbad : (⋃ s ∈ {s | s <:+ P.node}, ⋃ m ∈ Iic P.node.length,
      {ξ | Pt.pt s m ξ ∉ g ⁻¹' Ioi (1 / 2)}).Finite :=
    hS.biUnion fun s hs ↦ (finite_Iic _).biUnion fun m _ ↦ (isOpen_iff.1 hU).1 s m
      ((by norm_num : (1 / 2 : ℝ) < 2 / 3).trans (P.gt g (hHG hg) s hs))
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hbad.countable
  have hβ' : ∀ s, s <:+ P.node → ∀ m ≤ P.node.length, ∀ ξ, β < ξ → 1 / 2 < g (.pt s m ξ) :=
    fun s hs m hm ξ hξ ↦ by
      by_contra h
      exact hξ.not_ge (hβ (mem_biUnion hs (mem_biUnion hm h)))
  let D : Set Pt := ⋃ s ∈ {s | s <:+ P.node}, ⋃ m ∈ Iic P.node.length,
    {x | x = .star s ∨ ∃ ξ, β < ξ ∧ x = .pt s m ξ}
  have hD : IsCompact D := hS.isCompact_biUnion fun s _ ↦ (finite_Iic _).isCompact_biUnion
    fun m _ ↦ isCompact_of_subset_ray (t := s) (m := m) (.inl rfl) fun x hx ↦
      hx.imp_right fun ⟨ξ, _, h⟩ ↦ ⟨ξ, h⟩
  obtain ⟨a, ha⟩ := ((tendsto_modify g β P.node).eventually (hH.mem_nhds hg)).exists
  have hnew : ∀ s, s <:+ P.node → s ≠ (β, a) :: P.node := fun s hs h ↦ by
    have := hs.length_le
    rw [h, List.length_cons] at this
    omega
  have hgD : MapsTo (modify g ((β, a) :: P.node)) D (Ioi (1 / 2)) := by
    intro x hx
    simp only [D, mem_iUnion] at hx
    obtain ⟨s, hs, m, hm, hx⟩ := hx
    have hxn : x ∉ fan ((β, a) :: P.node) := by
      rintro (h | ⟨_, _, h⟩)
      · rcases hx with rfl | ⟨ξ, -, rfl⟩ <;> cases h
        exact hnew _ hs rfl
      · rcases hx with rfl | ⟨ξ, -, rfl⟩ <;> cases h
        exact hnew _ hs rfl
    rw [mem_Ioi, modify_of_notMem g hxn]
    rcases hx with rfl | ⟨ξ, hξ, rfl⟩
    · exact (by norm_num : (1 / 2 : ℝ) < 2 / 3).trans (P.gt g (hHG hg) s hs)
    · exact hβ' s hs m hm ξ hξ
  refine ⟨⟨(β, a) :: P.node,
    H ∩ ({h | 2 / 3 < h (.star ((β, a) :: P.node))} ∩ {h | MapsTo h D (Ioi (1 / 2))}),
    hH.inter ((isOpen_lt continuous_const (continuous_eval_const _)).inter
      (ContinuousMap.isOpen_setOfPred_mapsTo hD isOpen_Ioi)), ⟨_, ha, ?_, hgD⟩,
    fun h hh ↦ P.lt h (hHG hh.1), fun h hh s hs ↦ ?_⟩, ⟨(β, a), rfl, fun h hh s hs m hm ξ hξ ↦ ?_⟩,
    inter_subset_left⟩
  · rw [mem_ofPred, modify_star]
    norm_num
  · rcases List.suffix_cons_iff.1 hs with rfl | hs
    · exact hh.2.1
    · exact P.gt h (hHG hh.1) s hs
  · exact hh.2.2 (mem_biUnion hs (mem_biUnion hm (.inr ⟨ξ, hξ, rfl⟩)))

private theorem res_suffix (b : ℕ → OmegaOne × ℕ) {i k : ℕ} (h : i ≤ k) :
    PiNat.res b i <:+ PiNat.res b k := by
  induction k, h using Nat.le_induction with
  | base => exact List.suffix_rfl
  | succ k _ ih => rw [PiNat.res_succ]; exact ih.trans (List.suffix_cons _ _)

private theorem iInter_eq_empty (P : ℕ → Pos) (h0 : (P 0).node = [])
    (hP : ∀ n, Move (P n) (P (n + 1))) : ⋂ n, (P n).G = ∅ := by
  refine eq_empty_of_forall_notMem fun h hh ↦ ?_
  rw [mem_iInter] at hh
  choose b hb hbG using hP
  have hn : ∀ n, (P n).node = PiNat.res b n := fun n ↦ by
    induction n with
    | zero => rw [h0, PiNat.res_zero]
    | succ n ih => rw [hb n, ih, PiNat.res_succ]
  obtain ⟨Z, hZ, hZh⟩ := (isOpen_iff.1 (isOpen_Iio.preimage h.continuous)).2
    (show h .p < 1 / 3 from (P 0).lt h (hh 0))
  obtain ⟨i, hi⟩ := (hZ.2 b).exists
  refine hi (Filter.mem_of_superset univ_mem fun m _ ↦ hZh fun hlt ↦ ?_)
  have h1 := hbG (max i m) h (hh _) (PiNat.res b i) 
    (by rw [hn]; exact res_suffix b (le_max_left i m)) m
    (by rw [hn, PiNat.res_length]; exact le_max_right i m) _ (lt_theta b _)
  have h2 : h (.pt (PiNat.res b i) m (theta b)) < 1 / 3 := hlt
  linarith

private theorem not_baireSpace : ¬ BaireSpace C(Pt, ℝ) := by
  have h1 : IsOpen ({h : C(Pt, ℝ) | h .p < 1 / 3} ∩ {h | 2 / 3 < h (.star [])}) :=
    (isOpen_lt (continuous_eval_const _) continuous_const).inter
      (isOpen_lt continuous_const (continuous_eval_const _))
  refine BanachMazurTree.not_baireSpace (G := Pos.G) (R := Move) (fun P ↦ ⟨P.isOpen, P.nonempty⟩)
    exists_move ⟨[], _, h1, ⟨modify 0 [], ?_, ?_⟩, fun h hh ↦ hh.1, fun h hh s hs ↦ ?_⟩
    fun P h ↦ iInter_eq_empty P (by rw [h])
  · rw [mem_ofPred, modify_of_notMem 0 (small_fan []).1.1]
    norm_num
  · rw [mem_ofPred, modify_star]
    norm_num
  · rw [List.suffix_nil.1 hs]
    exact hh.2

/-- The Moving-Off Property of a Tychonoff space `X` does not imply that `C(X, ℝ)` with the
compact-open topology is a Baire space. -/
theorem op1431 : ¬ Chattanooga6MovingOffPropertyCharacterizesCkBaire := fun h ↦
  not_baireSpace ((h Pt inferInstance).2 hasMovingOffProperty)

end TopologyByExample.OpenProblems.Resolved.MovingOffBaire

end
