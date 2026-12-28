/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Block
public import TopologyByExample.Theorems.MaltsevCompact.K.InitialValues
public import TopologyByExample.Theorems.MaltsevCompact.K.StepClass

/-!
# The forward index of a padded coordinate block

The forward equations leave the first n entries free. Only the
coordinate summand may be nonzero at position n, and all later entries
vanish. These are actual fibrewise isomorphisms, so the calculation is
valid on the Grothendieck group without a cancellation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Block

variable (B : Block χ E F)

variable {n : ℕ} {x : X} {u : ℕ → E.V}

theorem equations (h : (B.padded n).Solution x u) (i : ℕ) :
    (B.l.f.a x (u (i+n+1))).1 = 0 ∧ (B.l.f.a x (u (i+n))).2 = 0 := by
  have e := h.equation i
  rw [B.padded_apply, ← add_assoc] at e
  have f := B.r.mono x ((B.l.f.a x (u (i+n+1))).1, (B.l.f.a x (u (i+n))).2)
    (Prod.ext (Bundle.left (B.l.f.maps x _ (h.fixed (i+n+1))))
    (Bundle.right (B.l.f.maps x _ (h.fixed (i+n))))) e
  exact Prod.mk.inj f

theorem middle (h : (B.padded n).Solution x u) : (B.l.f.a x (u n)).2 = 0 := by
  simpa using (B.equations h 0).2

theorem vanish (h : (B.padded n).Solution x u) (j : ℕ) (hj : n < j) : u j = 0 := by
  obtain ⟨i, hi⟩ : ∃ i, j = i + n + 1 := ⟨j - n - 1, by omega⟩
  apply B.l.mono x _ (h.fixed j)
  rw [hi]
  refine Prod.ext (B.equations h i).1 ?_
  rw [show i + n + 1 = i + 1 + n from by omega]
  exact (B.equations h (i + 1)).2

theorem solution (h : ∀ i, E.p x (u i) = u i) (hm : (B.l.f.a x (u n)).2 = 0)
    (hz : ∀ i, n < i → u i = 0) : (B.padded n).Solution x u := by
  refine ⟨h, ?_, fun i ↦ ?_⟩
  · obtain ⟨j, -, hj⟩ := (Finset.range (n + 1)).exists_max_image
      (fun i ↦ ‖u i‖) (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero _))
    refine ⟨‖u j‖, fun i ↦ ?_⟩
    by_cases hi : i ≤ n
    · exact hj i (Finset.mem_range.mpr (by omega))
    · rw [hz i (by omega), norm_zero]
      exact norm_nonneg _
  · have e : (B.l.f.a x (u (i + n))).2 = 0 := by
      by_cases hi : i = 0
      · simpa [hi] using hm
      · rw [hz _ (by omega), map_zero]
        rfl
    rw [padded_apply, hz (i + (n+1)) (by omega), map_zero, e]
    exact map_zero _

/-- Prescribe the first n values together with a member of the remaining
coordinate summand. -/
theorem make (n : ℕ) (x : X) (u : ℕ → E.V) (hu : ∀ i, E.p x (u i) = u i)
    (b : B.H.V) (hb : B.H.p x b = b) :
    ∃ w, (B.padded n).Solution x w ∧ (∀ i < n, w i = u i) ∧ (B.l.f.a x (w n)).1 = b := by
  let v := B.l.r.a x (b, 0)
  have ht : (B.H.add B.J).p x (b, 0) = (b, 0) := Prod.ext hb (map_zero (B.J.p x))
  have hv : B.l.f.a x v = (b, 0) := B.l.right x (b, 0) ht
  let w := fun i ↦ if i < n then u i else if i = n then v else 0
  have he : w n = v := by simp [w]
  refine ⟨w, B.solution (fun i ↦ ?_) (by rw [he, hv]) (fun i hi ↦ ?_),
    fun i hi ↦ by simp [w, hi], by rw [he, hv]⟩
  · unfold w
    split
    · exact hu _
    · split
      · exact B.l.r.maps x _ ht
      · exact map_zero _
  · simp [w, hi.not_gt, hi.ne']

/-- Character-weighted class of an arbitrary parametrization of this
recurrence. -/
theorem index {P : Bundle X} (s : (B.padded n).Param P) :
    k P = (∑ i ∈ Finset.range n, twist (χ ^ i) (k E)) + twist (χ ^ n) (k B.H) := by
  obtain ⟨R, f, he, hi, ho⟩ := s.slots n
  let t := (((B.H.first B.J).comp B.l.f).twist (χ ^ n)).comp (s.value n)
  have h : P.Iso (R.add (B.H.twist (χ ^ n))) := by
    apply (f.pair t).iso_of_bijective
    · intro x v hv e
      have hs := s.valid x v hv
      apply s.inject x v hv
      intro i
      rcases lt_trichotomy i n with h | rfl | h
      · exact hi x v (congrArg Prod.fst e) i h
      · apply B.l.mono x _ (hs.fixed i)
        exact Prod.ext (congrArg Prod.snd e) (B.middle hs)
      · exact B.vanish hs i h
    · rintro x ⟨y,b⟩ h
      obtain ⟨u, hu, hx⟩ := ho x y (Bundle.left h)
      obtain ⟨w, hw, ha, hb⟩ := B.make n x u hu b (Bundle.right h)
      obtain ⟨v, hv, e⟩ := s.onto x w hw
      refine ⟨v, hv, Prod.ext (hx v fun i h ↦ (e i).trans (ha i h)) ?_⟩
      change (B.l.f.a x ((s.value n).a x v)).1 = b
      rw [e, hb]
  rw [h.eq, k_add, he, twist_k]

end Block

end TopologyByExample.MaltsevCompact.K
