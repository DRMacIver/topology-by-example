/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Spaces.Kulesza.Metrizable
public import TopologyByExample.Spaces.Kulesza.NotClopenSeparated

/-!
# Distance sets and Kulesza's space

O. V. Sipacheva, *Nonequality of dimensions for metric groups*, Topology Appl. 155
(2008), 2063–2083, §3, gives an obstruction to embedding Kulesza's space in a metrizable
group of small inductive dimension zero. We prove a clopen diagonal obstruction directly
by shifting the second coordinate. This uses the regular-prefix theorem of the project's
Kulesza development and answers both parts of Moscow Question 1.17.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace Order
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Kulesza

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2062

open Classical in
/-- Increase the second coordinate precisely when it is isolated in the ordinal space. -/
def raiseAtOne (x : KuleszaSpace) (i : ℕ) : OmegaOne :=
  if i = 1 ∧ ¬ IsSuccLimit (x.val i) then succ (x.val i) else x.val i

theorem limit_raise {x : KuleszaSpace} {i : ℕ} (hi : IsSuccLimit (raiseAtOne x i)) :
    IsSuccLimit (x.val i) ∧ raiseAtOne x i = x.val i := by
  unfold raiseAtOne at *
  split at hi
  · exact False.elim (not_isSuccLimit_succ _ hi)
  · exact ⟨hi, ite_eq_right (by assumption)⟩

/-- The shift respects the prescribed tails beyond each limit coordinate. -/
def shift (x : KuleszaSpace) : KuleszaSpace := by
  refine ⟨raiseAtOne x, fun h => x.property.1 (limit_raise h).1, ?_⟩
  intro k hk
  obtain ⟨h, he⟩ := limit_raise hk
  obtain ⟨huniq, hcode, htail⟩ := x.property.2 k h
  have hpos := pos_of_isSuccLimit x h
  refine ⟨fun j hj => huniq j (limit_raise hj).1, ?_, ?_⟩
  · rw [he, raiseAtOne, ite_eq_right (by omega)]
    exact hcode
  · intro j
    rw [raiseAtOne, ite_eq_right (by omega)]
    exact htail j

theorem shift_fixed {x : KuleszaSpace} (h : IsSuccLimit (x.val 1)) : shift x = x := by
  apply Subtype.ext
  funext i
  change raiseAtOne x i = _
  exact ite_eq_right (fun ⟨hi, hn⟩ => hn (hi.symm ▸ h))

theorem shift_moves {x : KuleszaSpace} (h : ¬ IsSuccLimit (x.val 1)) : x ≠ shift x := by
  intro he
  have hh : x.val 1 = raiseAtOne x 1 := congrArg (fun z : KuleszaSpace => z.val 1) he
  rw [raiseAtOne, ite_eq_left ⟨rfl, h⟩] at hh
  exact (lt_succ _).ne hh

theorem continuous_shift : Continuous shift := by
  rw [continuous_iff_continuousAt]
  intro x
  refine ((nhds_hasBasis_nbhd x).tendsto_iff (nhds_hasBasis_nbhd (shift x))).mpr ?_
  intro m _
  refine ⟨m, trivial, ?_⟩
  intro y hy i hi
  change (IsSuccLimit (raiseAtOne x i) →
    ladder (raiseAtOne x i) m < raiseAtOne y i ∧ raiseAtOne y i ≤ raiseAtOne x i) ∧
      (¬ IsSuccLimit (raiseAtOne x i) → raiseAtOne y i = raiseAtOne x i)
  by_cases hx : IsSuccLimit (x.val i)
  · have he : raiseAtOne x i = x.val i := ite_eq_right (fun h => h.2 hx)
    rw [he]
    refine ⟨fun _ => ?_, fun h => (h hx).elim⟩
    obtain ⟨hlo, hhi⟩ := (hy i hi).1 hx
    unfold raiseAtOne
    split
    · next h =>
        have hlt := lt_of_le_of_ne hhi fun hh => h.2 (hh.symm ▸ hx)
        exact ⟨hlo.trans (lt_succ _), (hx.succ_lt hlt).le⟩
    · exact ⟨hlo, hhi⟩
  · refine ⟨fun h => (hx (limit_raise h).1).elim, fun _ => ?_⟩
    unfold raiseAtOne
    rw [(hy i hi).2 hx]

theorem small_ind_zero : SmallInductiveDimLe 0 KuleszaSpace := by
  rw [SmallInductiveDimLe]
  intro x U ho hx
  obtain ⟨m, -, hm⟩ := (nhds_hasBasis_nbhd x).mem_iff.mp (ho.mem_nhds hx)
  exact ⟨nbhd m x, (isClopen_nbhd m x).2, mem_nbhd_self m x, hm,
    (isClopen_nbhd m x).frontier_eq⟩

/-- Every clopen superset of the fixed points is regular at the one-letter zero prefix. -/
theorem regular_at_zero {U : Set KuleszaSpace} (hu : IsClopen U)
    (hf : ∀ x, shift x = x → x ∈ U) : Reg U [⊥] := by
  have h0 : ∀ y ∈ [(⊥ : OmegaOne)], ¬ IsSuccLimit y := by simp [not_isSuccLimit_bot]
  refine (reg_or_reg_compl hu (List.cons_ne_nil _ _) h0).resolve_right ?_
  intro h
  obtain ⟨α, t, ha, ht, hp⟩ :=
    exists_limitPt_mem hu.2.isClosed_compl (List.cons_ne_nil _ _) h0 h
  exact hp (hf _ (shift_fixed ha))

/-- No countable intersection of clopens can give exactly the fixed points of the shift. -/
theorem common_moved_point (U : ℕ → Set KuleszaSpace) (hu : ∀ n, IsClopen (U n))
    (hf : ∀ n x, shift x = x → x ∈ U n) :
    ∃ x : KuleszaSpace, x ≠ shift x ∧ ∀ n, x ∈ U n := by
  have hex (n : ℕ) : ∃ f, RegBy (U n) [⊥] f := regular_at_zero (hu n) (hf n)
  choose f hreg using hex
  have hb (l : List OmegaOne) : ∃ b : OmegaOne, ∀ n, f n l ≤ b := by
    obtain ⟨b, h⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n => f n l)
    exact ⟨b, fun n => h (mem_range_self n)⟩
  choose g hg using hb
  obtain ⟨c, hc⟩ := exists_seq_eq_next (fun l => succ (g l))
  have hn (i : ℕ) : ¬ IsSuccLimit (c i) := by rw [hc]; exact not_isSuccLimit_succ _
  have ho (n : ℕ) : Obeys (f n) c := by
    intro i
    refine ⟨hn i, ?_⟩
    exact (hg _ _).trans_lt ((lt_succ _).trans_eq (hc i).symm)
  have h0 : ∀ y ∈ [(⊥ : OmegaOne)], ¬ IsSuccLimit y := by simp [not_isSuccLimit_bot]
  let x : KuleszaSpace := ⟨pt [⊥] c, pt_mem_kSet h0 hn⟩
  exact ⟨x, shift_moves (hn 0), fun n => hreg n c (ho n) x rfl⟩

/-- A continuous nonnegative function vanishing exactly on the fixed points has no
arbitrarily small clopen neighborhoods of its zero set within its strict sublevels. -/
theorem sublevel_obstruction (g : KuleszaSpace → ℝ) (hn : ∀ x, 0 ≤ g x)
    (hz : ∀ x, g x = 0 ↔ x = shift x)
    (hc : ∀ ε : ℝ, 0 < ε → ∃ V, IsClopen V ∧ (∀ x, g x = 0 → x ∈ V) ∧
      ∀ x ∈ V, g x < ε) : False := by
  choose V hv hf he using fun n : ℕ => hc (1 / (n + 1)) (by positivity)
  obtain ⟨x, hne, hx⟩ := common_moved_point V hv fun n y hy => hf n y ((hz y).mpr hy.symm)
  have hp : 0 < g x := lt_of_le_of_ne (hn _) (fun h => hne ((hz x).mp h.symm))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hp
  exact (he n x (hx n)).not_ge hn.le

theorem continuous_displacement (d : KuleszaSpace → KuleszaSpace → ℝ)
    (hz : ∀ x y, d x y = 0 ↔ x = y) (hs : ∀ x y, d x y = d y x)
    (ht : ∀ x y z, d x z ≤ d x y + d y z)
    (ho : ∀ U : Set KuleszaSpace, IsOpen U ↔
      ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y | d x y < ε} ⊆ U) :
    Continuous fun x => d x (shift x) := by
  let := MetricSpace.ofDistTopology d (fun x => (hz x x).mpr rfl) hs ht
    (fun U => by simpa only [Set.subset_def, mem_ofPred_eq] using ho U)
    (fun x y => (hz x y).mp)
  exact continuous_id.dist continuous_shift

/-- TBE-OP-2062. A rational distance set would supply clopens at irrational radii. -/
theorem no_rational_distances :
    ¬ Opit2Ch57To70.MoscowZeroDimMetricSpaceRationalDistanceSet := by
  intro h
  obtain ⟨d, hn, hz, hs, ht, ho, hr⟩ := h KuleszaSpace metrizableSpace small_ind_zero
  let g (x : KuleszaSpace) := d x (shift x)
  have hg : Continuous g := continuous_displacement d hz hs ht ho
  apply sublevel_obstruction g (fun x => hn x _) (fun x => hz x _)
  intro ε hε
  obtain ⟨r, hirr, hr0, hrε⟩ := exists_irrational_btwn hε
  have he : {x | g x < r} = {x | g x ≤ r} := by
    ext x
    obtain ⟨q, hq⟩ := hr x (shift x)
    change g x < r ↔ g x ≤ r
    exact ⟨le_of_lt, fun h => lt_of_le_of_ne h (fun he => hirr.ne_rat q (he.symm.trans hq))⟩
  refine ⟨{x | g x < r}, ⟨?_, isOpen_lt hg continuous_const⟩, ?_, ?_⟩
  · rw [he]
    exact isClosed_le hg continuous_const
  · intro x hx
    change g x < r
    exact hx.symm ▸ hr0
  · exact fun x hx => lt_trans hx hrε

/-- TBE-OP-2063. A zero-dimensional distance set has arbitrarily small clopen
neighborhoods of zero, which pull back along the displacement map. -/
theorem no_zero_dimensional_distances :
    ¬ Opit2Ch57To70.MoscowZeroDimMetricSpaceZeroDimDistanceSet := by
  intro h
  obtain ⟨d, hn, hz, hs, ht, ho, hi⟩ := h KuleszaSpace metrizableSpace small_ind_zero
  let D := range (fun z : KuleszaSpace × KuleszaSpace => d z.1 z.2)
  let g (x : KuleszaSpace) := d x (shift x)
  let G (x : KuleszaSpace) : D := ⟨g x, (x, shift x), rfl⟩
  have hG : Continuous G := (continuous_displacement d hz hs ht ho).subtype_mk _
  apply sublevel_obstruction g (fun x => hn x _) (fun x => hz x _)
  intro ε hε
  let x : KuleszaSpace := ⟨fun _ => ⊥, not_isSuccLimit_bot,
    fun _ h => (not_isSuccLimit_bot h).elim⟩
  let z : D := ⟨0, (x, x), (hz x x).mpr rfl⟩
  rw [SmallInductiveDimLe] at hi
  obtain ⟨V, -, hv, hsub, hfront⟩ :=
    hi z {u : D | u.val < ε} (isOpen_lt continuous_subtypeVal continuous_const) hε
  refine ⟨G ⁻¹' V, (isClopen_iff_frontier_eq_empty.mpr hfront).preimage hG, ?_,
    fun y hy => hsub hy⟩
  intro y hy
  have he : G y = z := Subtype.ext hy
  change G y ∈ V
  exact he.symm ▸ hv

end TopologyByExample.OpenProblems.Solutions.TbeOp2062
