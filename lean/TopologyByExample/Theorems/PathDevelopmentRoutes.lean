/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin029

/-!
# Fundamental group labels on a semilocally simple cover

Closing paths by a choice of routes from a basepoint gives a multiplicative
label invariant under homotopy. On each chart this label is the difference
of two endpoint labels. The construction allows several path components in
every chart and extends trivially off the basepoint component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Path.Homotopic.Quotient

namespace TopologyByExample.FreeCharts

variable {X : Type*} [TopologicalSpace X]

private theorem endpoint_labels {G : Type*} [Group G] (U : Set X)
    (hU : ∀ {a b : X} (p q : Path a b), (∀ t, p t ∈ U) → (∀ t, q t ∈ U) → p.Homotopic q)
    (v : ∀ {a b : X}, Path a b → G)
    (ht : ∀ {a b c : X} (p : Path a b) (q : Path b c), v (p.trans q) = v q * v p)
    (hh : ∀ {a b : X} (p q : Path a b), p.Homotopic q → v p = v q) :
    ∃ g : X → G, ∀ {a b : X} (p : Path a b), (∀ t, p t ∈ U) → (g b)⁻¹ * g a = v p := by
  classical
  let point (S : Set X) (h : S.Nonempty) := h.choose
  let r (a : X) (ha : a ∈ U) := point (pathComponentIn U a) (pathComponentIn_nonempty_iff.mpr ha)
  have hr (a : X) (ha : a ∈ U) : JoinedIn U a (r a ha) :=
    (pathComponentIn_nonempty_iff.mpr ha).choose_spec
  let g (a : X) := if ha : a ∈ U then v (hr a ha).somePath else 1
  have hg (a : X) (ha : a ∈ U) : ∃ q : Path a (r a ha), (∀ t, q t ∈ U) ∧ g a = v q :=
    ⟨(hr a ha).somePath, (hr a ha).somePath_mem, dite_eq_left ha⟩
  refine ⟨g, ?_⟩
  intro a b p hp
  have hab : JoinedIn U a b := ⟨p, hp⟩
  have he : r b hab.target_mem = r a hab.source_mem := by
    unfold r
    congr 1
    exact pathComponentIn_congr hab
  have hb := hg b hab.target_mem
  rw [he] at hb
  obtain ⟨q, hq, hgb⟩ := hb
  obtain ⟨s, hs, hga⟩ := hg a hab.source_mem
  have hpq : ∀ t, (p.trans q) t ∈ U := by
    intro t
    rw [Path.trans_apply]
    split
    · exact hp _
    exact hq _
  rw [hga, hgb, hh s (p.trans q) (hU _ _ hs hpq), ht, inv_mul_cancel_left]

/-- Close paths to loops at a basepoint. On a suitable open cover this
homotopy-invariant assignment factors through endpoint labels. -/
theorem routes (x : X) (hs : CWComplexes.SemilocallySimple X) :
    ∃ (U : X → Set X) (g : X → X → FundamentalGroup X x)
      (v : ∀ {a b : X}, Path a b → FundamentalGroup X x),
      (∀ i, IsOpen (U i)) ∧ (∀ i, i ∈ U i) ∧
      (∀ i {a b : X} (p : Path a b), (∀ t, p t ∈ U i) → (g i b)⁻¹ * g i a = v p) ∧
      (∀ {a b c : X} (p : Path a b) (q : Path b c), v (p.trans q) = v q * v p) ∧
      (∀ p : Path x x, v p = FundamentalGroup.fromPath (mk p)) ∧
      (∀ {a b : X} (p : Path a b), v p.symm = (v p)⁻¹) ∧
      (∀ {a b : X} (p q : Path a b), p.Homotopic q → v p = v q) := by
  classical
  let e (a : X) (ha : Joined x a) :=
    (mk (Joined.refl x).somePath).symm.trans (mk ha.somePath)
  have ex : e x (Joined.refl x) = refl x := symm_trans _
  let v {a b : X} (p : Path a b) : FundamentalGroup X x :=
    if ha : Joined x a then
      FundamentalGroup.fromPath ((e a ha).trans ((mk p).trans (e b (ha.trans ⟨p⟩)).symm))
    else 1
  have hh {a b : X} (p q : Path a b) (h : p.Homotopic q) : v p = v q := by
    by_cases ha : Joined x a
    · simp only [v, dite_eq_left ha, Path.Homotopic.Quotient.eq.mpr h]
    simp only [v, dite_eq_right ha]
  have ht {a b c : X} (p : Path a b) (q : Path b c) : v (p.trans q) = v q * v p := by
    by_cases ha : Joined x a
    · have hb : Joined x b := ha.trans ⟨p⟩
      have hc : Joined x c := hb.trans ⟨q⟩
      simp only [v, dite_eq_left ha, dite_eq_left hb, mk_trans]
      change FundamentalGroup.fromPath _ = FundamentalGroup.fromPath
        (((e a ha).trans ((mk p).trans (e b hb).symm)).trans
          ((e b hb).trans ((mk q).trans (e c hc).symm)))
      rw [trans_assoc (mk p), trans_assoc (e a ha), trans_assoc (mk p),
        ← trans_assoc (e b hb).symm,
        symm_trans, refl_trans]
    have hb : ¬ Joined x b := fun h ↦ ha (h.trans ⟨p.symm⟩)
    simp only [v, dite_eq_right ha, dite_eq_right hb, one_mul]
  choose U ho hu hU using hs
  choose g hg using fun i ↦ endpoint_labels (U i) (hU i) v ht hh
  refine ⟨U, g, v, ho, hu, hg, ht, ?_, ?_, hh⟩
  · intro p
    have he : (Path.Homotopic.Quotient.refl x).symm = .refl x := by
      simpa only [trans_refl] using symm_trans (Path.Homotopic.Quotient.refl x)
    simp only [v, dite_eq_left (Joined.refl x), ex, he, refl_trans, trans_refl]
  · intro a b p
    apply eq_inv_of_mul_eq_one_left
    rw [← ht, hh _ _ (Path.Homotopic.trans_symm p)]
    by_cases ha : Joined x a
    · simp only [v, dite_eq_left ha, mk_refl, refl_trans, trans_symm]
      rfl
    exact dite_eq_right ha

end TopologyByExample.FreeCharts
