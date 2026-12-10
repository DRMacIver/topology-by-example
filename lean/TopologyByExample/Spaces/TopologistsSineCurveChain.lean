/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesClassic2

/-!
# TBE-OP-4919: a locally compact noncompact Polish space with the fixed-point property

We disprove `FrontierMined.SharpnessPolishLocallyCompactNonCompactNotFppNoLc`: dropping local
connectedness, a noncompact locally compact Polish space can have the fixed-point property.

Join a sequence of closed topologist's sine curves end to end, inside the countable power of
the curve, choosing the graph endpoint as the left endpoint precisely at the square indices.
The two path components of each curve are asymmetric: the graph is dense and the vertical
interval is closed. Using the fixed-point property of each curve, a fixed-point-free self-map
would have to move every joint forward by an eventually constant number of blocks, and the
growing gaps between the squares rule out every such shift.

The construction and proof were proposed by OpenAI's Codex; no published source recording this
example was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/
public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Spaces.TopologistsSineCurveChain

/-- One closed topologist's sine curve block in the chain. -/
public abbrev Block := ClosedTopologistsSineCurve
private abbrev tip := ClosedTopologistsSineCurve.one
private abbrev foot := ClosedTopologistsSineCurve.origin

private theorem not_joined_ends : ¬ Joined tip foot := by
  rw [ClosedTopologistsSineCurve.joined_iff]
  simp [ClosedTopologistsSineCurve.one, ClosedTopologistsSineCurve.origin]

private theorem dense_graph : Dense {x : Block | Joined tip x} := by
  intro x
  apply closure_subtype.mpr
  have hsub : SineCurves.graph ⊆ Subtype.val '' {x : Block | Joined tip x} := by
    intro y hy
    refine ⟨⟨y, Or.inl hy⟩, (ClosedTopologistsSineCurve.joined_iff _ _).mpr ?_, rfl⟩
    have hpos := (SineCurves.of_mem_graph hy).1.1
    change ((1 : ℝ) = 0 ↔ y.1 = 0)
    simp [hpos.ne']
  apply closure_mono hsub
  rw [SineCurves.closure_graph]
  exact x.property

private def Square (n : ℕ) : Prop := ∃ r : ℕ, r * r = n

private def left (n : ℕ) : Block := by
  classical exact if Square n then tip else foot

private def right (n : ℕ) : Block := by
  classical exact if Square n then foot else tip

private theorem ends_not_joined (n : ℕ) : ¬ Joined (left n) (right n) := by
  by_cases h : Square n
  · simpa [left, right, h] using not_joined_ends
  · simpa [left, right, h] using fun hj : Joined foot tip ↦ not_joined_ends hj.symm

private theorem ends_ne (n : ℕ) : left n ≠ right n := fun he ↦
  ends_not_joined n (he ▸ Joined.refl _)

/-- Ambient countable product of closed topologist's sine curves. -/
public abbrev Ambient := ℕ → Block

/-- A coordinate still short of its right endpoint fixes every later coordinate on the left. -/
public def chain : Set Ambient :=
  {z | ∀ i j : ℕ, i < j → z i = right i ∨ z j = left j}

private theorem closed_chain : IsClosed chain := by
  simp only [chain, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    (isClosed_eq (continuous_apply i) continuous_const).union
      (isClosed_eq (continuous_apply j) continuous_const)

/-- Carrier of the sine-curve chain inside the countable product. -/
public def carrier : Set Ambient := chain ∩ {right}ᶜ
/-- A chain of closed topologist's sine curves joined end to end. -/
public abbrev Space := ↥carrier

public instance : IsCompletelyMetrizableSpace Space := by
  have : IsCompletelyMetrizableSpace Block := ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
  exact (closed_chain.isGδ.inter isOpen_compl_singleton.isGδ).isCompletelyMetrizableSpace

public instance : LocallyCompactSpace Space :=
  (closed_chain.isLocallyClosed.inter isOpen_compl_singleton.isLocallyClosed).locallyCompactSpace

private def coord (n : ℕ) (z : Space) : Block := z.val n

private theorem continuous_coord (n : ℕ) : Continuous (coord n) :=
  (continuous_apply n).comp continuous_subtypeVal

private def insertAt (n : ℕ) (x : Block) (i : ℕ) : Block :=
  if i < n then right i else if i = n then x else left i

private def block (n : ℕ) (x : Block) : Space := by
  refine ⟨insertAt n x, fun i j hij ↦ ?_, ?_⟩
  · by_cases hi : i < n
    · exact Or.inl (ite_eq_left hi)
    · exact Or.inr (by simp [insertAt, show ¬ j < n by omega, show j ≠ n by omega])
  · intro he
    have h := congrFun (show insertAt n x = right from he) (n + 1)
    exact ends_ne _ (by simpa [insertAt] using h)

private theorem continuous_block (n : ℕ) : Continuous (block n) := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  change Continuous fun x ↦ insertAt n x i
  rcases lt_trichotomy i n with h | rfl | h
  · simpa only [insertAt, h, ite_true] using
      (continuous_const : Continuous fun _ : Block ↦ right i)
  · simp only [insertAt, lt_self_iff_false, ite_false, ite_true]
    exact continuous_id
  · simpa [insertAt, h.not_gt, h.ne'] using
      (continuous_const : Continuous fun _ : Block ↦ left i)

private def joint (n : ℕ) := block n (left n)

private theorem joint_coord (n i : ℕ) : coord i (joint n) = if i < n then right i else left i := by
  change insertAt n (left n) i = _
  by_cases h : i = n <;> simp [insertAt, h]

private theorem block_right (n : ℕ) : block n (right n) = joint (n + 1) := by
  apply Subtype.ext
  funext i
  change insertAt n (right n) i = coord i (joint (n + 1))
  rw [joint_coord]
  rcases lt_trichotomy i n with h | rfl | h
  · simp [insertAt, h, h.le]
  · simp [insertAt]
  · simp [insertAt, h.not_gt, h.not_ge, h.ne']

private theorem coord_block (n : ℕ) (x : Block) : coord n (block n x) = x := by
  simp [coord, block, insertAt]

/-- The chain of sine curves is not compact. -/
public theorem not_compact : ¬ CompactSpace Space := by
  intro h
  have hc : IsClosed carrier := (isCompact_iff_compactSpace.mpr h).isClosed
  have ht : Tendsto (fun n ↦ (joint n).val) atTop (𝓝 right) := by
    refine tendsto_pi_nhds.mpr fun i ↦ ?_
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (joint_coord n i).trans (ite_eq_left hn) |>.symm
  exact (hc.mem_of_tendsto ht (.of_forall fun n ↦ (joint n).property)).2 rfl

private theorem ordered {i j : ℕ} (z : Space) (hij : i < j) :
    coord i z = right i ∨ coord j z = left j := z.property.1 i j hij

private theorem exists_left_component (z : Space) : ∃ i, ¬ Joined (coord i z) (right i) := by
  by_contra! h
  apply z.property.2
  funext i
  exact (ordered z (Nat.lt_succ_self i)).resolve_right fun he ↦
    ends_not_joined _ (he ▸ h (i + 1))

/-- First coordinate outside the path component of its right endpoint. -/
private def label (z : Space) : ℕ := by
  classical exact Nat.find (exists_left_component z)

private theorem label_spec (z : Space) : ¬ Joined (coord (label z) z) (right (label z)) := by
  classical exact Nat.find_spec (exists_left_component z)

private theorem joined_of_lt_label {i : ℕ} {z : Space} (hi : i < label z) :
    Joined (coord i z) (right i) := by
  classical exact not_not.mp (Nat.find_min (exists_left_component z) hi)

private theorem coord_after {i : ℕ} {z : Space} (hi : label z < i) : coord i z = left i :=
  (ordered z hi).resolve_left fun he ↦ label_spec z (he ▸ Joined.refl _)

private theorem coord_before {i : ℕ} {z : Space} (hi : i + 1 < label z) :
    coord i z = right i :=
  (ordered z (Nat.lt_succ_self i)).resolve_right fun he ↦
    ends_not_joined _ (he ▸ joined_of_lt_label hi)

private theorem label_eq_of_joined {x y : Space} (h : Joined x y) : label x = label y := by
  have hcoord (i : ℕ) := h.map (continuous_coord i)
  rcases lt_trichotomy (label x) (label y) with hlt | hEq | hgt
  · exact (label_spec x ((hcoord _).trans (joined_of_lt_label hlt))).elim
  · exact hEq
  · exact (label_spec y ((hcoord _).symm.trans (joined_of_lt_label hgt))).elim

private theorem on_dense_component {g : Block → Space} (hg : Continuous g)
    (x : Block) (hx : Joined tip x) : label (g tip) = label (g x) :=
  label_eq_of_joined (hx.map hg)

private theorem image_coord_after {g : Block → Space} (hg : Continuous g) {i : ℕ}
    (hi : label (g tip) < i) (x : Block) : coord i (g x) = left i := by
  apply closure_minimal (s := {x : Block | Joined tip x}) _
    (isClosed_eq ((continuous_coord i).comp hg) continuous_const) (dense_graph x)
  exact fun y hy ↦ coord_after ((on_dense_component hg y hy) ▸ hi)

private theorem image_coord_before {g : Block → Space} (hg : Continuous g) {i : ℕ}
    (hi : i + 1 < label (g tip)) (x : Block) : coord i (g x) = right i := by
  apply closure_minimal (s := {x : Block | Joined tip x}) _
    (isClosed_eq ((continuous_coord i).comp hg) continuous_const) (dense_graph x)
  exact fun y hy ↦ coord_before ((on_dense_component hg y hy) ▸ hi)

/-- The graph is dense, so the coordinates fixed on its image stay fixed on the whole block.
Only a neighboring label can occur on the vertical segment. -/
private theorem image_label_bounds {g : Block → Space} (hg : Continuous g) (x : Block) :
    label (g x) ≤ label (g tip) + 1 ∧ label (g tip) ≤ label (g x) + 1 := by
  constructor
  · by_contra! h
    have he := image_coord_after hg (Nat.lt_succ_self (label (g tip))) x
    exact ends_not_joined _ (he ▸ joined_of_lt_label h)
  · by_contra! h
    have he := image_coord_before hg h x
    exact label_spec (g x) (he.symm ▸ Joined.refl _)

private theorem eq_block_of_interior {n : ℕ} {x : Block} {z : Space} (hx : coord n z = x)
    (hl : x ≠ left n) (hr : x ≠ right n) : z = block n x := by
  apply Subtype.ext
  funext i
  change coord i z = insertAt n x i
  rcases lt_trichotomy i n with hi | rfl | hi
  · simpa only [insertAt, hi, ite_true] using
      (ordered z hi).resolve_right (hx ▸ hl)
  · simpa [insertAt] using hx
  · simpa [insertAt, hi.not_gt, hi.ne'] using (ordered z hi).resolve_left (hx ▸ hr)

private theorem eq_joint {n : ℕ} {z : Space} (hbefore : ∀ i < n, coord i z = right i)
    (hat : coord n z = left n) : z = joint n := by
  apply Subtype.ext
  funext i
  change coord i z = coord i (joint n)
  rw [joint_coord]
  rcases lt_trichotomy i n with hi | rfl | hi
  · simpa [hi] using hbefore i hi
  · simpa using hat
  · simpa [hi.not_gt] using (ordered z hi).resolve_left (hat ▸ ends_ne n)

/-- A fixed-point-free map must send each joint strictly past itself. The fixed point of the
coordinate self-map of one block can only be its right endpoint. -/
private theorem moves_forward {f : Space → Space} (hf : Continuous f) (hm : ∀ z, f z ≠ z)
    (n : ℕ) : coord n (f (joint n)) ≠ left n := by
  induction n with
  | zero =>
    exact fun h ↦ hm _ (eq_joint (fun i hi ↦ (Nat.not_lt_zero i hi).elim) h)
  | succ n ih =>
    let g := f ∘ block n
    have hg : Continuous g := hf.comp (continuous_block n)
    obtain ⟨x, hx⟩ := PolishSpaces.closedSineCurve_fixedPointProperty.out (coord n ∘ g)
      ((continuous_coord n).comp hg)
    change coord n (g x) = x at hx
    have hl : x ≠ left n := by
      rintro rfl
      exact ih hx
    have hr : x = right n := by
      by_contra h
      exact hm _ (eq_block_of_interior hx hl h)
    have hprev : coord n (f (joint (n + 1))) = right n := by
      simpa only [hr, g, Function.comp_apply, block_right] using hx
    intro hat
    apply hm _
    refine eq_joint ?_ hat
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
    · exact (ordered _ hlt).resolve_right (hprev ▸ (ends_ne n).symm)
    · exact hprev

private theorem label_step {f : Space → Space} (hf : Continuous f) (n : ℕ) :
    label (f (joint (n + 1))) ≤ label (f (joint n)) + 1 := by
  let g := f ∘ block n
  have hg : Continuous g := hf.comp (continuous_block n)
  change label (f (joint (n + 1))) ≤ label (g (left n)) + 1
  rw [← block_right]
  change label (g (right n)) ≤ label (g (left n)) + 1
  by_cases hn : Square n
  · simpa only [left, hn, ite_true] using (image_label_bounds hg (right n)).1
  · simpa only [right, hn, ite_false] using (image_label_bounds hg (left n)).2

/-- If c(n) ≥ n and c(n+1) ≤ c(n)+1, then c(n) − n is eventually constant. -/
private theorem eventually_shift {c : ℕ → ℕ} (hl : ∀ n, n ≤ c n)
    (hs : ∀ n, c (n + 1) ≤ c n + 1) : ∃ N k, ∀ n ≥ N, c n = n + k := by
  let d (n : ℕ) := c n - n
  have hd : Antitone d := antitone_nat_of_succ_le fun n ↦ by
    dsimp [d]
    have := hs n
    omega
  obtain ⟨N, hN⟩ := Nat.sInf_mem (range_nonempty d)
  refine ⟨N, d N, fun n hn ↦ ?_⟩
  have hle : d N ≤ d n := hN ▸ Nat.sInf_le (mem_range_self n)
  have he := hle.antisymm (hd hn)
  have hcn := hl n
  dsimp [d] at he ⊢
  omega

private theorem not_square_add {m k : ℕ} (hk : 0 < k) (hkm : k ≤ m) :
    ¬ Square (m * m + k) := by
  rintro ⟨r, hr⟩
  by_cases h : r ≤ m
  · have hle := Nat.mul_le_mul h h
    omega
  · have hle := Nat.mul_le_mul (show m + 1 ≤ r by omega) (show m + 1 ≤ r by omega)
    nlinarith

private theorem not_joined_tip_iff (x : Block) : ¬ Joined x tip ↔ x.val.1 = 0 := by
  simp [ClosedTopologistsSineCurve.joined_iff, ClosedTopologistsSineCurve.one]

/-- The chain of sine curves has the fixed-point property. -/
public theorem fixedPoint : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra! hm
  have hmove := moves_forward hf hm
  let c (n : ℕ) := label (f (joint n))
  have hle (n : ℕ) : n ≤ c n := by
    by_contra! hn
    exact hmove n (coord_after hn)
  obtain ⟨N, k, hshift⟩ := eventually_shift hle (label_step hf)
  let m := N + k + 1
  let n := m * m
  have hn : N ≤ n := by
    have h := Nat.le_mul_self m
    dsimp [n, m] at *
    omega
  have hs : Square n := ⟨m, rfl⟩
  let g := f ∘ block n
  have hg : Continuous g := hf.comp (continuous_block n)
  have htip : g tip = f (joint n) := by simp [g, joint, left, hs]
  have hend : g (right n) = f (joint (n + 1)) := by simp [g, block_right]
  have hc : label (g tip) = n + k := htip ▸ hshift n hn
  cases k with
  | zero =>
    have hi : label (g tip) < n + 1 := by omega
    have h := image_coord_after hg hi (right n)
    exact hmove (n + 1) (hend ▸ h)
  | succ k =>
    let j := n + (k + 1)
    have hj : ¬ Square j := not_square_add (Nat.succ_pos _) (by dsimp [m]; omega)
    have hright : right j = tip := by simp [right, hj]
    have haxis (x : Block) (hx : Joined tip x) : (coord j (g x)).val.1 = 0 := by
      have he : label (g x) = j := (on_dense_component hg x hx).symm.trans hc
      have h := label_spec (g x)
      rw [he, hright] at h
      exact (not_joined_tip_iff _).mp h
    have hall (x : Block) : (coord j (g x)).val.1 = 0 := by
      apply closure_minimal (s := {x : Block | Joined tip x}) _
        (isClosed_eq (continuous_fst.comp (continuous_subtypeVal.comp
          ((continuous_coord j).comp hg))) continuous_const) (dense_graph x)
      exact fun y hy ↦ haxis y hy
    have hnext : j < label (g (right n)) := by
      rw [hend]
      change j < c (n + 1)
      rw [hshift _ (by omega)]
      dsimp [j]
      omega
    have hjr := joined_of_lt_label hnext
    rw [hright] at hjr
    exact (not_joined_tip_iff _).mpr (hall (right n)) hjr

/-- The chain of sine curves is separable. -/
public theorem separableSpace : SeparableSpace Space := inferInstance

/-- The chain of sine curves is not path-connected, because its zeroth coordinate projects onto
the closed topologist's sine curve. -/
public theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace Space := by
  intro h
  obtain ⟨γ⟩ := h.joined (block 0 tip) (block 0 foot)
  have hjb : Joined tip foot :=
    ⟨(γ.map (continuous_coord 0)).cast (by simp [coord, block, insertAt])
      (by simp [coord, block, insertAt])⟩
  exact (not_joined_tip_iff foot).mpr (by simp [foot, ClosedTopologistsSineCurve.origin]) hjb.symm

end TopologyByExample.Spaces.TopologistsSineCurveChain
