/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Trace

/-!
# Bounded restrictions of formulas on a collapsed domain

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T A : Type} [LinearOrder T] {R : Ground T} {M N : Frame T}
    {v w : List (A → T)} {p : List T} {b : T}

/-- The structure codes no new relations on any initial interval it contains. -/
def Earlier (R : Ground T) (M : Frame T) : Prop :=
  ∀ b, Iic b ⊆ M.carrier → ∀ q : Query, Trace R M b (q.eval M)

/-- There is a relation on the base not defined on any bounded segment. -/
def Gap (R : Ground T) (M : Frame T) : Prop :=
  ∃ q : Query, ¬Trace R M R.bound (q.eval M)

theorem Earlier.reads (h : Earlier R M) (hb : Iic b ⊆ M.carrier)
    (hv : Ranges (Iic b) v) (hp : Inside M.carrier p) {P : A → Prop}
    (hr : Reads (fun _ ↦ M) (v ++ constants A p) P) : Coded R v P := by
  obtain ⟨q, hq⟩ := hr
  exact (h _ hb q v _ p hv hp (List.Subset.refl _)).congr hq

theorem Earlier.relative {s} (h : Earlier R M) (hs : Relative N M p s)
    (hp : Inside M.carrier p) : Earlier R N := by
  intro b hb q A v w r hv hr hw
  apply h.reads (hb.trans hs.sub) hv (inside_append.mpr ⟨hr.mono hs.sub, hp⟩)
  rw [constants, List.map_append]
  exact hs.eval q (fun _ hx ↦ List.mem_append_right _ (List.mem_append_right _ hx))
    (fun _ hx ↦ append_both (List.Subset.refl _) (List.subset_append_left _ _) (hw hx))
    (((hv.mono hb).append (ranges_constants A hr)).sub hw |>.mono (hs.sub.trans hs.scope))

theorem cut_earlier (h : b ∈ R.carrier) : Earlier R (R.cut b) := by
  intro _ _ q A v w p _ hp hw
  exact ⟨_, h, p, hp, read_query q hw⟩

theorem open_cut_earlier (h : b ∈ R.carrier) : Earlier R (R.on (Iio b)) :=
  (cut_earlier h).relative (relative_Iio (M := R.cut b) (b := b) Iio_subset_Iic_self)
    (by simp [Ground.cut, Frame.on])

theorem Ranges.map_fixed [WellFoundedLT T] {f : T → T} (h : Ranges (Iic b) v)
    (g : Compression f M.carrier N.carrier) (hb : Iic b ⊆ M.carrier) :
    v.map (f ∘ ·) = v := by
  suffices v.map (f ∘ ·) = v.map id from this.trans (List.map_id _)
  apply List.map_congr_left
  intro x hx
  funext i
  have hl : x i ≤ b := h i _ (List.mem_map_of_mem hx)
  exact g.fixed (hb hl) ((Iio_subset_Iic_self.trans (Iic_subset_Iic.mpr hl)).trans hb)

theorem Copy.earlier [WellFoundedLT T] {f : T → T} (g : Copy f M N) (h : Earlier R N) :
    Earlier R M := by
  intro b hb q A v w p hv hp hw
  have h' : Iic b ⊆ N.carrier := by
    intro x hx
    have he := g.order.fixed (hb hx)
      ((Iio_subset_Iic_self.trans (Iic_subset_Iic.mpr hx)).trans hb)
    exact he ▸ g.order.maps (hb hx)
  have hs : w.map (f ∘ ·) ⊆ v ++ constants A (p.map f) := by
    have ht := List.map_subset (f ∘ ·) hw
    rw [List.map_append, hv.map_fixed g.order hb] at ht
    simpa only [constants, List.map_map, Function.comp_def] using ht
  have hi := ((hv.mono hb).append (ranges_constants A hp)).sub hw
  refine (h _ h' q v _ _ hv (hp.map g.order.maps) hs).congr fun i ↦ ?_
  simpa only [values, List.map_map, Function.comp_def] using (g.eval q (hi i)).symm

end TopologyByExample.Approachability
