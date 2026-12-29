/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Terminal.Speed
import TopologyByExample.Theorems.FixedPointCompactExtension

/-!
# Preserving fixed points during acceleration

An axial change in a chart can be installed on a tube where
the given map is already strictly forward.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {a b : ℝ} {l : ℝ → ℝ}

/-- The part of the chart carried strictly forwards within the chart. -/
def ahead (f : X ≃ₜ X) (e : Space → X) : Set Space :=
  {x | ∃ y, f (e x) = e y ∧ x.1 < y.1}

theorem open_ahead (he : IsOpenEmbedding e) : IsOpen (ahead f e) := by
  let V := {p : Space × Space | p.1.1 < p.2.1}
  have hv : IsOpen V := isOpen_lt continuous_fst.fst continuous_snd.fst
  have h := (IsOpenMap.id.prodMap he.isOpenMap) _ hv
  have heq : ahead f e = (fun x ↦ (x, f (e x))) ⁻¹' (Prod.map id e '' V) := by
    ext x
    constructor
    · rintro ⟨y, hy, hx⟩
      exact ⟨(x, y), hx, Prod.ext rfl hy.symm⟩
    rintro ⟨⟨y, z⟩, hlt, heq⟩
    have hy : y = x := congrArg Prod.fst heq
    subst y
    exact ⟨z, (congrArg Prod.snd heq).symm, hlt⟩
  rw [heq]
  exact h.preimage (continuous_id.prodMk (f.continuous.comp he.continuous))

/-- Region available for compactly supported changes away from the
endpoints. -/
def offEnds (e : Space → X) (O : Set X) : Set X :=
  O \ {e 0, e (1, 0)}

theorem open_offEnds (e : Space → X) (ho : IsOpen O) : IsOpen (offEnds e O) :=
  ho.sdiff ((finite_singleton _).insert _).isClosed

theorem axis_offEnds (he : IsOpenEmbedding e) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O)
    {s} (hs : s ∈ Ioo (0 : ℝ) 1) : e (s, 0) ∈ offEnds e O := by
  refine ⟨ha _ (Ioo_subset_Icc_self hs), ?_⟩
  rintro (h | h)
  · exact hs.1.ne (congrArg Prod.fst (he.injective h)).symm
  exact hs.2.ne (congrArg Prod.fst (he.injective (mem_singleton_iff.mp h)))

/-- A forward change of the parameter preserving the fixed set. -/
structure Speedup (f : X ≃ₜ X) (e : Space → X) (O : Set X)
    (c v : ℝ) (P : Isotopy X) : Prop where
  /-- Compact support off the endpoints. -/
  support : Supported P (offEnds e O)
  /-- No new or lost fixed points. -/
  fixed : ∀ x, f (P.map 1 x) = x ↔ f x = x
  /-- The axis stays on itself and the terminal part advances past
  a chosen parameter. -/
  axis : ∀ s ∈ Icc (0 : ℝ) 1, ∃ t ∈ Icc (0 : ℝ) 1,
    P.map 1 (e (s, 0)) = e (t, 0) ∧ s ≤ t ∧ (c ≤ s → v ≤ t)

theorem speedup (T : Tent f e O a b l) (he : IsOpenEmbedding e)
    (ho : IsOpen O) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O)
    {c v : ℝ} (hc : 0 < c) (hv : c < v) (hv' : v < 1) :
    ∃ P, Speedup f e O c v P := by
  let U := ahead f e ∩ e ⁻¹' offEnds e O
  have hu : IsOpen U := (open_ahead he).inter ((open_offEnds e ho).preimage he.continuous)
  have h (s) (hs : s ∈ Ioo (0 : ℝ) 1) : (s, 0) ∈ U := by
    obtain ⟨t, -, ht, ht'⟩ := T.image s (Ioo_subset_Icc_self hs)
    exact ⟨⟨_, ht, ht' hs⟩, axis_offEnds he ha hs⟩
  obtain ⟨R, ⟨K, hk, hK, hR⟩, hinc, hmv⟩ := slide hc hv hv' hu h
  obtain ⟨P, hP, hp⟩ := extend_compact_isotopy he hk hR
  refine ⟨P, ⟨_, hk.image he.continuous, image_subset_iff.mpr (fun _ hx ↦ (hK hx).2),
    hP⟩, fun x ↦ ?_, fun s hs ↦ ?_⟩
  · by_cases hx : x ∈ e '' K
    · obtain ⟨p, hpk, rfl⟩ := hx
      rw [hp]
      have hg (z) (hz : z ∈ K) (hl : p.1 ≤ z.1) : f (e z) ≠ e p := by
        obtain ⟨y, hy, hzy⟩ := (hK hz).1
        intro heq
        exact (hl.trans_lt hzy).ne (congrArg Prod.fst (he.injective (heq.symm.trans hy)))
      exact iff_of_false (hg _ (Isotopy.mapsTo_supportedIn hR 1 hpk) (hinc p))
        (hg p hpk le_rfl)
    rw [hP 1 x hx]
  obtain ⟨t, ht, hm, hn⟩ := hmv s hs
  exact ⟨t, ht, (hp 1 _).trans (congrArg e hm), hn⟩

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
