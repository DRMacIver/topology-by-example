/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Order.Filter.Curry
import Mathlib.Order.Hom.Set
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Nat.Pairing

/-!
# TBE-OP-4909: a torsion homeomorphism group that is not compact-open topological

We prove `HomeoGroupsFrontierTorsionNotCompactOpenHomeoGroup`. The space has an apex, a chain of
markers `mark i` whose neighbourhoods are the tails above `i`, and above each index `j` a
triple of isolated leaves; the apex sees the first leaves `leaf j 0` along all `j` and the
second leaves `leaf j 1` along the first coordinate of `Nat.unpair j`. Homeomorphisms fix the
markers and the apex (by specialization) and permute each triple, so every homeomorphism has
order dividing `6`. Along the index `j = Nat.pair n k` (with `k → ∞` first, then `n → ∞`), the
transpositions of the first and second leaves and of the second and third leaves both tend to
the identity in the compact-open topology, but their composites send `leaf j 0` to `leaf j 2`,
outside the neighbourhood `hood 0` of the compact set `{apex} ∪ {leaf j 0}`; so composition is
not continuous.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/
public section

open Set Filter Topology Function

namespace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

/-- Space with torsion homeomorphism group of exponent 6 and non-topological compact-open group. -/
public inductive Point where
  | apex
  | mark (height : ℕ)
  | leaf (index : ℕ) (color : Fin 3)
  deriving DecidableEq

open Point

/-- Tail neighbourhood of `mark m`. -/
public def tail (m : ℕ) : Set Point := ofPred fun
  | apex => False
  | mark j | leaf j _ => m ≤ j

/-- Basic neighbourhood of `apex`. -/
public def hood (n : ℕ) : Set Point := ofPred fun
  | apex => True
  | mark _ => False
  | leaf j t => (t = 0 ∧ n ≤ j) ∨ (t = 1 ∧ n ≤ j.unpair.1)

private theorem hood_anti {m n : ℕ} (hmn : m ≤ n) : hood n ⊆ hood m := by
  rintro (_ | j | ⟨j, t⟩) h
  · trivial
  · exact h
  · exact h.imp (And.imp_right (hmn.trans ·)) (And.imp_right (hmn.trans ·))

public instance : TopologicalSpace Point where
  IsOpen U := (∀ m, mark m ∈ U → tail m ⊆ U) ∧ (apex ∈ U → ∃ n, hood n ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ subset_univ _, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun m h ↦ subset_inter (hu.1 m h.1) (hv.1 m h.2), fun h ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 h.1
    obtain ⟨k, hk⟩ := hv.2 h.2
    exact ⟨max n k, subset_inter ((hood_anti (le_max_left ..)).trans hn)
      ((hood_anti (le_max_right ..)).trans hk)⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_⟩
    · rintro m ⟨U, hUF, hm⟩
      exact ((hF U hUF).1 m hm).trans (subset_sUnion_of_mem hUF)
    · rintro ⟨U, hUF, ha⟩
      obtain ⟨n, hn⟩ := (hF U hUF).2 ha
      exact ⟨n, hn.trans (subset_sUnion_of_mem hUF)⟩

private theorem tail_open (m : ℕ) : IsOpen (tail m) := by
  refine ⟨fun j hj ↦ ?_, False.elim⟩
  rintro (_ | k | ⟨k, t⟩) hk
  · exact hk
  · exact Nat.le_trans (show m ≤ j from hj) hk
  · exact Nat.le_trans (show m ≤ j from hj) hk

private theorem hood_open (n : ℕ) : IsOpen (hood n) :=
  ⟨fun _ ↦ False.elim, fun _ ↦ ⟨n, Subset.rfl⟩⟩

private theorem leaf_open (i : ℕ) (t : Fin 3) : IsOpen ({leaf i t} : Set Point) :=
  ⟨by simp, by simp⟩

private theorem finite_of_isolated {K : Set Point} (hk : IsCompact K) (ha : apex ∉ K)
    (hm : ∀ m, mark m ∉ K) : K.Finite := by
  apply hk.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro (_ | m | ⟨i, t⟩) hx
  · exact (ha hx).elim
  · exact (hm _ hx).elim
  · exact ⟨{leaf i t}, leaf_open .., by simp [hx]⟩

/-! ### The action on markers and triples -/

private theorem specializes_mark (x : Point) (m : ℕ) : x ⤳ mark m ↔ x ∈ tail m :=
  ⟨fun h ↦ h.mem_open (tail_open m) (le_refl m),
    fun hx ↦ specializes_iff_forall_open.mpr fun _ hU hm ↦ hU.1 m hm hx⟩

private theorem apex_specializer {x : Point} (h : x ⤳ apex) : x = apex := by
  cases x with
  | apex => rfl
  | mark m => exact (h.mem_open (hood_open 0) trivial : False).elim
  | leaf i t =>
    have H := h.mem_open (hood_open (i + 1)) trivial
    change (t = 0 ∧ i + 1 ≤ i) ∨ (t = 1 ∧ i + 1 ≤ i.unpair.1) at H
    have := Nat.unpair_left_le i
    omega

private theorem mark_intrinsic (x : Point) :
    (∃ m, x = mark m) ↔ ∃ y ≠ x, y ⤳ x := by
  constructor
  · rintro ⟨m, rfl⟩
    exact ⟨mark (m + 1), by simp, (specializes_mark ..).mpr (Nat.le_succ m)⟩
  · rintro ⟨y, hy, h⟩
    cases x with
    | apex => exact (hy (apex_specializer h)).elim
    | mark m => exact ⟨m, rfl⟩
    | leaf i t => exact (hy (h.mem_open (leaf_open i t) rfl)).elim

private theorem sends_mark (e : Point ≃ₜ Point) (m : ℕ) : ∃ j, e (mark m) = mark j := by
  obtain ⟨y, hy, h⟩ := (mark_intrinsic _).mp ⟨m, rfl⟩
  exact (mark_intrinsic _).mpr ⟨e y, e.injective.ne hy, h.map e.continuous⟩

private theorem fix_mark (e : Point ≃ₜ Point) (m : ℕ) : e (mark m) = mark m := by
  choose f hf using sends_mark e
  choose g hg using sends_mark e.symm
  let a : ℕ ≃o ℕ :=
    { toFun := f
      invFun := g
      left_inv := fun i ↦ Point.mark.inj (by rw [← hg, ← hf, e.symm_apply_apply])
      right_inv := fun i ↦ Point.mark.inj (by rw [← hf, ← hg, e.apply_symm_apply])
      map_rel_iff' := by
        intro i j
        change f i ≤ f j ↔ i ≤ j
        change mark (f j) ∈ tail (f i) ↔ mark j ∈ tail i
        rw [← specializes_mark, ← specializes_mark, ← hf, ← hf]
        exact ⟨fun h ↦ by simpa using h.map e.symm.continuous, fun h ↦ h.map e.continuous⟩ }
  have eq : a = OrderIso.refl ℕ := Subsingleton.elim ..
  exact (hf m).trans (congrArg mark (DFunLike.congr_fun eq m))

private theorem fix_apex (e : Point ≃ₜ Point) : e apex = apex := by
  cases hx : e apex with
  | apex => rfl
  | mark m => exact (Point.noConfusion (e.injective (hx.trans (fix_mark e m).symm)))
  | leaf i t =>
    have H : e apex ⤳ mark i := hx ▸ (specializes_mark ..).mpr (le_refl i)
    have H' := H.map e.symm.continuous
    rw [e.symm_apply_apply, fix_mark] at H'
    exact ((specializes_mark ..).mp H' : False).elim

private theorem sends_leaf (e : Point ≃ₜ Point) (i : ℕ) (t : Fin 3) :
    ∃ s, e (leaf i t) = leaf i s := by
  cases hx : e (leaf i t) with
  | apex => exact (Point.noConfusion (e.injective (hx.trans (fix_apex e).symm)))
  | mark m => exact (Point.noConfusion (e.injective (hx.trans (fix_mark e m).symm)))
  | leaf j s =>
    have cut (m : ℕ) : m ≤ j ↔ m ≤ i := by
      change leaf j s ∈ tail m ↔ leaf i t ∈ tail m
      rw [← specializes_mark, ← specializes_mark, ← hx, ← fix_mark e m]
      constructor
      · intro h
        have h' := h.map e.symm.continuous
        simpa only [e.symm_apply_apply, fix_mark] using h'
      · intro h
        rw [fix_mark] at h
        simpa only [fix_mark] using h.map e.continuous
    exact ⟨s, by rw [le_antisymm ((cut j).mp le_rfl) ((cut i).mpr le_rfl)]⟩

/-- Every homeomorphism of `Point` has finite order (dividing 6). -/
public theorem torsion : TorsionHomeomorphismGroup Point := by
  refine ⟨fun e ↦ ⟨6, by decide, funext fun x ↦ ?_⟩⟩
  cases x with
  | apex => exact IsFixedPt.iterate (fix_apex e) 6
  | mark m => exact IsFixedPt.iterate (fix_mark e m) 6
  | leaf i t =>
    choose f hf using sends_leaf e i
    choose g hg using sends_leaf e.symm i
    let a : Equiv.Perm (Fin 3) :=
      { toFun := f
        invFun := g
        left_inv := fun s ↦ (Point.leaf.inj (by rw [← hg, ← hf, e.symm_apply_apply])).2
        right_inv := fun s ↦ (Point.leaf.inj (by rw [← hf, ← hg, e.apply_symm_apply])).2 }
    have commute : Semiconj (leaf i) a e := fun s ↦ (hf s).symm
    have ord : a ^ 6 = 1 := by
      simpa [Fintype.card_perm, Nat.factorial] using pow_card_eq_one (x := a)
    have six := (commute.iterate_right 6 t).symm
    simpa only [← Equiv.Perm.coe_pow, ord, Equiv.Perm.coe_one, id_eq] using six

/-! ### Compact-open composition -/

private def flip (i : ℕ) (a b : Fin 3) := Equiv.swap (leaf i a) (leaf i b)

private theorem flip_maps {K U : Set Point} (hKU : K ⊆ U) {i : ℕ} {a b : Fin 3}
    (ha : leaf i a ∈ K → leaf i b ∈ U) (hb : leaf i b ∈ K → leaf i a ∈ U) :
    MapsTo (flip i a b) K U := by
  intro x hx
  by_cases hxa : x = leaf i a
  · simpa [hxa, flip] using ha (hxa ▸ hx)
  by_cases hxb : x = leaf i b
  · simpa [hxb, flip] using hb (hxb ▸ hx)
  rw [show flip i a b x = x from Equiv.swap_apply_of_ne_of_ne hxa hxb]
  exact hKU hx

private theorem hood_avoids (i : ℕ) (a : Fin 3) : leaf i a ∉ hood (i + 1) := by
  change ¬ ((a = 0 ∧ i + 1 ≤ i) ∨ (a = 1 ∧ i + 1 ≤ i.unpair.1))
  have := Nat.unpair_left_le i
  omega

private theorem continuous_flip (i : ℕ) (a b : Fin 3) : Continuous (flip i a b) := by
  apply continuous_def.mpr
  intro U hU
  constructor
  · intro m hm
    have hm' : mark m ∈ U := by simpa [flip, Equiv.swap_apply_def] using hm
    exact flip_maps (hU.1 m hm') (fun hx ↦ hU.1 m hm' (show leaf i b ∈ tail m from hx))
      (fun hx ↦ hU.1 m hm' (show leaf i a ∈ tail m from hx))
  · intro hp
    have hp' : apex ∈ U := by simpa [flip, Equiv.swap_apply_def] using hp
    obtain ⟨n, hn⟩ := hU.2 hp'
    refine ⟨max n (i + 1), flip_maps ((hood_anti (le_max_left ..)).trans hn) ?_ ?_⟩
    · exact fun h ↦ (hood_avoids i a (hood_anti (le_max_right ..) h)).elim
    · exact fun h ↦ (hood_avoids i b (hood_anti (le_max_right ..) h)).elim

private def motion (i : ℕ) (a b : Fin 3) : Point ≃ₜ Point where
  toEquiv := flip i a b
  continuous_toFun := continuous_flip i a b
  continuous_invFun := continuous_flip i a b

private theorem eventually_fix {F : Set Point} (hF : F.Finite) (a b : Fin 3) :
    ∀ᶠ i in atTop, ∀ x ∈ F, motion i a b x = x := by
  apply hF.eventually_all.mpr
  rintro (_ | m | ⟨j, t⟩) _
  · exact Eventually.of_forall fun _ ↦ Equiv.swap_apply_of_ne_of_ne (by simp) (by simp)
  · exact Eventually.of_forall fun _ ↦ Equiv.swap_apply_of_ne_of_ne (by simp) (by simp)
  · filter_upwards [eventually_gt_atTop j] with i hi
    exact Equiv.swap_apply_of_ne_of_ne (by simp [hi.ne]) (by simp [hi.ne])

private abbrev along : Filter (ℕ × ℕ) := (atTop : Filter ℕ).curry atTop

private def step (a b : Fin 3) (v : ℕ × ℕ) := motion (Nat.pair v.1 v.2) a b

private theorem marker_case {K U : Set Point} (hKU : K ⊆ U) (hU : IsOpen U)
    {m : ℕ} (hm : mark m ∈ K) (a b : Fin 3) :
    ∀ᶠ v in along, MapsTo (step a b v) K U := by
  apply eventually_curry_iff.mpr
  filter_upwards [eventually_ge_atTop m] with n hn
  apply Eventually.of_forall
  intro k
  have h (t : Fin 3) : leaf (Nat.pair n k) t ∈ U :=
    hU.1 m (hKU hm) (hn.trans (Nat.left_le_pair ..))
  exact flip_maps hKU (fun _ ↦ h b) (fun _ ↦ h a)

private theorem first_maps {K U : Set Point} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) : ∀ᶠ v in along, MapsTo (step 0 1 v) K U := by
  by_cases hm : ∃ m, mark m ∈ K
  · exact marker_case hKU hU hm.choose_spec 0 1
  apply eventually_curry_iff.mpr
  by_cases ha : apex ∈ K
  · obtain ⟨N, hN⟩ := hU.2 (hKU ha)
    filter_upwards [eventually_ge_atTop N] with n hn
    apply Eventually.of_forall
    intro k
    refine flip_maps hKU (fun _ ↦ hN (Or.inr ⟨rfl, ?_⟩)) (fun _ ↦ hN (Or.inl ⟨rfl, ?_⟩))
    · simpa using hn
    · exact hn.trans (Nat.left_le_pair ..)
  · have hfin := finite_of_isolated hK ha (fun m h ↦ hm ⟨m, h⟩)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_fix hfin 0 1)
    filter_upwards [eventually_ge_atTop N] with n hn
    exact Eventually.of_forall fun k x hx ↦ by
      change motion (Nat.pair n k) 0 1 x ∈ U
      rw [hN _ (hn.trans (Nat.left_le_pair ..)) x hx]
      exact hKU hx

private theorem second_maps {K U : Set Point} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) : ∀ᶠ v in along, MapsTo (step 1 2 v) K U := by
  by_cases hm : ∃ m, mark m ∈ K
  · exact marker_case hKU hU hm.choose_spec 1 2
  apply eventually_curry_iff.mpr
  apply Eventually.of_forall
  intro n
  have hfin := finite_of_isolated (hK.diff (hood_open (n + 1)))
    (fun h ↦ h.2 trivial) (fun m h ↦ hm ⟨m, h.1⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_fix hfin 1 2)
  filter_upwards [eventually_ge_atTop N] with k hk x hx
  change motion (Nat.pair n k) 1 2 x ∈ U
  by_cases hxn : x ∈ hood (n + 1)
  · have h1 : x ≠ leaf (Nat.pair n k) 1 := by
      rintro rfl
      simp [hood] at hxn
    have h2 : x ≠ leaf (Nat.pair n k) 2 := by
      rintro rfl
      simp [hood] at hxn
    rw [show motion (Nat.pair n k) 1 2 x = x from Equiv.swap_apply_of_ne_of_ne h1 h2]
    exact hKU hx
  · rw [hN _ (hk.trans (Nat.right_le_pair ..)) x ⟨hx, hxn⟩]
    exact hKU hx

private def sequence : Set Point := insert apex (range (fun i ↦ leaf i 0))

private theorem sequence_compact : IsCompact sequence := by
  have conv : Tendsto (fun i ↦ leaf i 0) atTop (𝓝 apex) := by
    apply tendsto_nhds.mpr
    intro U hU hp
    obtain ⟨N, hN⟩ := hU.2 hp
    filter_upwards [eventually_ge_atTop N] with i hi
    exact hN (Or.inl ⟨rfl, hi⟩)
  exact conv.isCompact_insert_range

/-- Composition is discontinuous in the compact-open topology on `Homeo(Point)`. -/
public theorem composition_fails : ¬ CompactOpenHomeoGroup Point := by
  intro h
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  have induced : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) := .induced _
  have h1 : Tendsto (step 0 1) along (𝓝 (Homeomorph.refl Point)) :=
    induced.tendsto_nhds_iff.mpr (ContinuousMap.tendsto_nhds_compactOpen.mpr
      fun _ hK _ hU hKU ↦ first_maps hK hU hKU)
  have h2 : Tendsto (step 1 2) along (𝓝 (Homeomorph.refl Point)) :=
    induced.tendsto_nhds_iff.mpr (ContinuousMap.tendsto_nhds_compactOpen.mpr
      fun _ hK _ hU hKU ↦ second_maps hK hU hKU)
  have hc := h.continuous_comp.continuousAt.tendsto.comp (h1.prodMk_nhds h2)
  have ev := ContinuousMap.tendsto_nhds_compactOpen.mp (induced.tendsto_nhds_iff.mp hc)
    sequence sequence_compact (hood 0) (hood_open 0)
    (by rintro x (rfl | ⟨i, rfl⟩); exacts [trivial, Or.inl ⟨rfl, Nat.zero_le _⟩])
  obtain ⟨n, hn⟩ := (eventually_curry_iff.mp ev).exists
  obtain ⟨k, hk⟩ := hn.exists
  have bad := hk (x := leaf (Nat.pair n k) 0) (Or.inr ⟨_, rfl⟩)
  change flip (Nat.pair n k) 1 2 (flip (Nat.pair n k) 0 1 (leaf (Nat.pair n k) 0)) ∈ hood 0 at bad
  simp [flip, hood] at bad

end TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
