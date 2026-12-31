/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitSquare.Guess
import Mathlib.Topology.Maps.Proper.Basic

/-!
# The directional projections form a closed discrete family

The projections belonging to full labels are continuous plane-valued functions.
At a possible limit label t a pointwise limit of distinct projections would be
constant over t and equal to the direction from t everywhere else. There are
at least two directions of approach to the fibre, ruling out such a continuous
limit. Compactness of the set of labels makes this obstruction global.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitSquare

noncomputable section

/-- Pairs of continuous scalar functions with the pointwise topology. -/
public abbrev Square (p : Plan) := CpSpace (X p) × CpSpace (X p)
/-- Labels whose fibre is the entire plane. -/
public abbrev Full (p : Plan) := {t : Z // p t = some .full}

variable {p : Plan}

private def value (x : Coord) (f : Square p) : C :=
  (f.1.val (point p x), f.2.val (point p x))

private theorem continuous_value (x : Coord) : Continuous (value (p := p) x) :=
  ((continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst)).prodMk
    ((continuous_apply _).comp (continuous_subtypeVal.comp continuous_snd))

/-- The projection to the directional coordinate at a full label. -/
@[expose] public def probe (w : Full p) : Square p :=
  have hc : Continuous fun x : X p ↦ x.val.2 w.val :=
    (continuous_apply w.val).comp continuous_subtypeVal.snd
  (⟨_, hc.fst⟩, ⟨_, hc.snd⟩)

private theorem value_same (w : Full p) (d : C) : value (w.val, d) (probe w) = d := by
  change view (p w.val) w.val (w.val, d) = d
  rw [view_same, w.property]
  rfl

private theorem value_ne {w : Full p} {t : Z} (ht : t ≠ w.val) (d : C) :
    value (t, d) (probe w) = direction w.val t := by
  change view (p w.val) w.val (t, d) = _
  rw [view_ne _ ht, w.property]
  rfl

public theorem probe_injective (p : Plan) : Injective (probe (p := p)) := by
  intro w u he
  by_contra hn
  have hv : w.val ≠ u.val := fun h ↦ hn (Subtype.ext h)
  have h (d : C) := (value_same w d).symm.trans
    ((congrArg (value (w.val, d)) he).trans (value_ne hv d))
  exact zero_ne_one ((h 0).trans (h 1).symm)

private theorem limit_forced {t : Z} (d : C) (a : C)
    (ha : lens (p t) a = centre (p t) d)
    (g : CpSpace (X p)) {π : C → ℝ} (hc : Continuous π)
    (h : ∀ z, z ≠ t → ∀ u, g.val (point p (z, u)) = π (direction t z)) :
    g.val (point p (t, d)) = π a := by
  by_contra hn
  obtain ⟨U, V, ho, hv, hu, hm, hd⟩ := t2_separation hn
  obtain ⟨S, hs, B, hb, he⟩ := read_valid p g t d U (ho.mem_nhds hu)
  have ha' : a ∈ lens (p t) ⁻¹' interior B ∩ π ⁻¹' V :=
    ⟨mem_interior_iff_mem_nhds.mpr (ha.symm ▸ hb), hm⟩
  obtain ⟨z, hz, ht, hb', hv'⟩ := direction_dense hs
    ((isOpen_interior.preimage (continuous_lens _)).inter (hv.preimage hc)) ⟨a, ha'⟩
  have hval : g.val (point p (z, 0)) ∈ U := he (z, 0) hz (by
    rw [view_ne _ ht]
    exact interior_subset hb')
  exact hd.ne_of_mem hval hv' (h z ht 0)

private theorem distinct_faces (s : Mode) :
    ∃ (a b d e : C), a ≠ b ∧ lens s a = centre s d ∧ lens s b = centre s e := by
  rcases s with _ | (_ | ⟨a, b, h⟩)
  · exact ⟨0, 1, 0, 1, zero_ne_one, rfl, rfl⟩
  · exact ⟨0, 1, 0, 1, zero_ne_one, rfl, rfl⟩
  exact ⟨a, b, 0, 0, h, by simp [lens, centre], by simp [lens, centre]⟩

private theorem excludes_near (f : Square p) (t : Z) :
    ∃ V ∈ 𝓝 t, ∃ U ∈ 𝓝 f, ∀ w : Full p, w.val ∈ V → w.val ≠ t → probe w ∉ U := by
  by_cases h : ∀ z, z ≠ t → ∀ u : C, value (z, u) f = direction t z
  · obtain ⟨a, b, d, e, hab, ha, hb⟩ := distinct_faces (p t)
    have hd {v c : C} (he : lens (p t) c = centre (p t) v) : value (t, v) f = c :=
      Prod.ext (limit_forced v c he f.1 continuous_fst
        (fun z hz u ↦ congrArg Prod.fst (h z hz u))) (limit_forced v c he f.2 continuous_snd
        (fun z hz u ↦ congrArg Prod.snd (h z hz u)))
    let U := {g : Square p | value (t, d) g ≠ value (t, e) g}
    have ho : IsOpen U := isOpen_ne_fun (continuous_value _) (continuous_value _)
    have hf : f ∈ U := by
      change value (t, d) f ≠ value (t, e) f
      rwa [hd ha, hd hb]
    exact ⟨univ, univ_mem, U, ho.mem_nhds hf, fun w _ hne h ↦
      h ((value_ne hne.symm d).trans (value_ne hne.symm e).symm)⟩
  push Not at h
  obtain ⟨z, hzt, u, h⟩ := h
  have ho : IsOpen {g : Square p | value (z, u) g ≠ direction t z} :=
    isOpen_ne_fun (continuous_value _) continuous_const
  refine ⟨_, direction_constant hzt.symm, _, ho.mem_nhds h, fun w hw _ hne ↦ hne ?_⟩
  rw [value_ne hw.1.symm, direction_comm, hw.2, direction_comm]

/-- Images of arbitrary sets of full labels are closed. -/
public theorem probe_closed (A : Set (Full p)) : IsClosed (probe '' A) := by
  have : T35Space (CpSpace (X p)) := inferInstanceAs (T35Space {f : X p → ℝ // Continuous f})
  let H := {x : Z × Square p | ∃ w ∈ A, w.val = x.1 ∧ probe w = x.2}
  have he : probe '' A = Prod.snd '' H := by
    ext f
    exact ⟨fun ⟨w, hw, h⟩ ↦ ⟨(w.val, f), ⟨w, hw, rfl, h⟩, rfl⟩,
      fun ⟨_, ⟨w, hw, _, hp⟩, h⟩ ↦ ⟨w, hw, hp.trans h⟩⟩
  rw [he]
  refine isClosedMap_snd_of_compactSpace H (isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_))
  rintro ⟨t, f⟩ hx
  obtain ⟨V, hv, U, hu, h⟩ := excludes_near f t
  have hs : ∃ S ∈ 𝓝 f, ∀ w ∈ A, w.val = t → probe w ∉ S := by
    by_cases ha : ∃ w ∈ A, w.val = t
    · obtain ⟨w, hw, hwt⟩ := ha
      have hn : f ≠ probe w := fun h ↦ hx ⟨w, hw, hwt, h.symm⟩
      refine ⟨_, isOpen_compl_singleton.mem_nhds hn, fun u _ hu hm ↦ ?_⟩
      exact hm (congrArg probe (Subtype.ext (hu.trans hwt.symm)))
    exact ⟨univ, univ_mem, fun w hw he ↦ (ha ⟨w, hw, he⟩).elim⟩
  obtain ⟨S, hs, hc⟩ := hs
  refine mem_of_superset (prod_mem_nhds hv (inter_mem hu hs)) ?_
  rintro ⟨z, g⟩ ⟨hz, hu, hs⟩ ⟨w, hw, he, hp⟩
  change w.val = z at he
  change probe w = g at hp
  subst z g
  by_cases ht : w.val = t
  · exact hc _ hw ht hs
  exact h w hz ht hu

end

end TopologyByExample.OpenProblems.Resolved.SplitSquare
