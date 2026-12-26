/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAction.Markers

/-!
# Recovering points from a family of finite sets

Call a finite set good if it has at most seven members or lies in a
translate of a marker. Among the good sets the markers are maximal,
and their cardinalities distinguish their orbits. A permutation fixing
the six anchors and respecting this family must be the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PairAction

-- The two actions intentionally use different local configurations.
set_option linter.concreteInstances false

variable [Config]

/-- A translate of a marker can only be included in another marker if the
labels coincide. -/
theorem marker_inclusion (x y : Label) (g : G)
    (h : ∀ v ∈ marker x, g.val v ∈ marker y) : x = y := by
  have hc := Finset.card_le_card_of_injOn g.val (s := marker x) (t := marker y)
    (fun _ ↦ h _) g.val.injective.injOn
  rw [card_marker, card_marker] at hc
  have hr : rank x ≤ rank y := by omega
  obtain ⟨l, hl, he⟩ := represented g
  rw [← he] at h
  have hb : Before (rank y) l := before_of_five (s := marker x)
    (by rw [card_marker]; omega) (fun _ hv ↦ (marker_low hv).mono hr) hl
    (fun _ hv ↦ marker_low (h _ hv))
  by_contra hne
  have hsmall : ∀ v ∈ marker x, run l v ∈ core y := by
    intro v hv
    rcases marker_cases (h v hv) with hd | ⟨m, hm⟩
    · exact hd
    have hu : ¬ Old (rank y) v := by
      intro ho
      have hh := hb.old ho
      rw [hm] at hh
      exact (aux_ge y m).not_gt hh.1
    rcases marker_cases hv with hd | ⟨k, rfl⟩
    · exact (hu ((core_old hd).mono hr)).elim
    have hh : rank y ≤ aux x k :=
      le_of_not_gt fun h ↦ hu ⟨h, by simp [Low, root]⟩
    rw [fresh_root hl (fun _ ha ↦ (hb _ ha).trans_le hh)] at hm
    exact (hne (aux_inj (m := k) (n := m) (congrArg Prod.fst hm)).1).elim
  have hu := Finset.card_le_card_of_injOn (run l) (s := marker x) (t := core y)
    (fun _ ↦ hsmall _) (run l).injective.injOn
  rw [card_marker, card_core] at hu
  have := rank_ge x
  omega

private theorem transport {p : Equiv.Perm X} (x : Label)
    (h : Good ((marker x).image p)) :
    ∃ (y : Label) (g : G), rank x ≤ rank y ∧ ∀ v ∈ marker x, g.val (p v) ∈ marker y := by
  have hc : ((marker x).image p).card = 7 + rank x := by
    rw [Finset.card_image_of_injective _ p.injective, card_marker]
  rcases h with h | ⟨y, g, h⟩
  · have := rank_ge x
    omega
  have hu := Finset.card_le_card_of_injOn g.val (s := (marker x).image p) (t := marker y)
    (fun _ ↦ h _) g.val.injective.injOn
  rw [hc, card_marker] at hu
  exact ⟨y, g, by omega, fun _ hv ↦ h _ (Finset.mem_image_of_mem _ hv)⟩

private theorem idle (x : Label) (g : G) (h : ∀ v ∈ anchors, g.val v ∈ marker x) :
    ∀ v, g.val v = v := by
  obtain ⟨l, hl, he⟩ := represented g
  rw [← he] at h ⊢
  let s := anchors.erase ((run l).symm x.val)
  have hc : 4 < s.card := lt_of_lt_of_le (by rw [card_anchors]; decide)
    (Finset.pred_card_le_card_erase (s := anchors) (a := (run l).symm x.val))
  have hb : Before 0 l := by
    refine before_of_five hc (fun v hv ↦ ?_) hl (fun v hv ↦ ?_)
    · obtain ⟨n, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_erase.mp hv).2
      simp [Low, root]
    · obtain ⟨hn, hm⟩ := Finset.mem_erase.mp hv
      rcases marker_cases (h v hm) with hc | ⟨n, hroot⟩
      · rcases Finset.mem_insert.mp hc with hx | ha
        · exact (hn ((run l).eq_symm_apply.mpr hx)).elim
        · obtain ⟨n, -, he⟩ := Finset.mem_image.mp ha
          rw [← he]
          simp [Low, root]
      · simp [Low, hroot, root]
  cases l with
  | nil => exact fun _ ↦ rfl
  | cons i l => exact False.elim ((Nat.not_lt_zero i) (hb i List.mem_cons_self))

private theorem normalize_marker (p : Equiv.Perm X) (h : ∀ s, Good s → Good (s.image p))
    (h' : ∀ s, Good s → Good (s.image p.symm)) (x : Label) :
    ∃ g : G, ∀ v ∈ marker x, g.val (p v) ∈ marker x := by
  obtain ⟨y, g, hr, hy⟩ := transport x (h _ (good_marker x))
  let q := g.val.symm.trans p.symm
  have hq : Good ((marker y).image q) := by
    have ht := h' _ ((good_marker y).image (inv g))
    rw [Finset.image_image] at ht
    exact ht
  obtain ⟨z, k, hs, hz⟩ := transport (p := q) y hq
  have hxz : x = z := by
    apply marker_inclusion x z k
    intro v hv
    have := hz _ (hy v hv)
    simpa [q] using this
  subst z
  have hxy : x = y := rank_injective (le_antisymm hr hs)
  subst y
  exact ⟨g, hy⟩

/-- A word can return the displaced anchors to the anchor set. Use the
marker of a root beyond the levels of all their images. A word taking
that marker back to itself after the permutation cannot use any new
letter, so it cannot return an old image to an auxiliary root. -/
theorem normalize_anchors (p : Equiv.Perm X) (h : ∀ s, Good s → Good (s.image p))
    (h' : ∀ s, Good s → Good (s.image p.symm)) :
    ∃ g : G, ∀ v ∈ anchors, g.val (p v) ∈ anchors := by
  obtain ⟨n, hn⟩ := old_bound (anchors.image p)
  have hout : root (n + 6) ∉ anchors := by
    intro hm
    obtain ⟨i, hi, he⟩ := Finset.mem_image.mp hm
    have hu := Finset.mem_range.mp hi
    have ht : i = n + 6 := congrArg Prod.fst he
    omega
  let x : Label := ⟨root (n + 6), hout⟩
  have hxr : n + 6 < rank x := (numbering.choose_spec.2 x).2.1
  obtain ⟨g, hg⟩ := normalize_marker p h h' x
  obtain ⟨l, hl, he⟩ := represented g
  rw [← he] at hg
  have hm (v) (hv : v ∈ anchors) : run l (p v) ∈ marker x :=
    hg _ (Finset.mem_union_left _ (Finset.mem_insert_of_mem hv))
  have hc : 4 < (anchors.image p).card := by
    rw [Finset.card_image_of_injective _ p.injective, card_anchors]
    decide
  have hb : Before n l := by
    refine before_of_five hc (fun _ hv ↦ (hn _ hv).2) hl (fun v hv ↦ ?_)
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hv
    rcases marker_cases (hm w hw) with hd | ⟨m, hh⟩
    · rcases Finset.mem_insert.mp hd with ht | ht
      · rw [ht]
        simp [x, Low, root]
      · obtain ⟨i, -, hi⟩ := Finset.mem_image.mp ht
        rw [← hi]
        simp [Low, root]
    · simp [hh, Low, root]
  refine ⟨g, fun v hv ↦ ?_⟩
  rw [← he]
  have ho := (hb.old (hn _ (Finset.mem_image_of_mem _ hv))).1
  rcases marker_cases (hm v hv) with hd | ⟨m, hh⟩
  · rcases Finset.mem_insert.mp hd with ht | ht
    · rw [ht] at ho
      change n + 6 < n at ho
      omega
    · exact ht
  · rw [hh] at ho
    change aux x m < n at ho
    have := aux_ge x m
    omega

private theorem marker_fixed (p : Equiv.Perm X) (h : ∀ s, Good s → Good (s.image p))
    (h' : ∀ s, Good s → Good (s.image p.symm)) (ha : ∀ v, p v ∈ anchors ↔ v ∈ anchors)
    (x : Label) : p x.val ∈ marker x := by
  obtain ⟨g, hy⟩ := normalize_marker p h h' x
  have hg := idle x g fun v hv ↦ by
    have hs := (ha (p.symm v)).mp (by rwa [Equiv.apply_symm_apply])
    have hu := hy (p.symm v) (Finset.mem_union_left _ (Finset.mem_insert_of_mem hs))
    rwa [Equiv.apply_symm_apply] at hu
  have hm := hy x.val (Finset.mem_union_left _ (Finset.mem_insert_self ..))
  rwa [hg] at hm

omit [Config] in
private theorem rank_strict {x y : Label} (h : y.val ∈ marker x) (hne : x ≠ y) :
    rank x < rank y := by
  rcases marker_cases h with h | ⟨m, hm⟩
  · exact False.elim ((Finset.mem_insert.mp h).elim (fun he ↦ hne (Subtype.ext he.symm)) y.prop)
  · have ht : y.val.1 < rank y := (numbering.choose_spec.2 y).2.1
    rw [hm] at ht
    exact (aux_ge x m).trans_lt ht

/-- An automorphism preserving the six anchors setwise fixes their
complement pointwise. -/
theorem identity_off (p : Equiv.Perm X) (h : ∀ s, Good s → Good (s.image p))
    (h' : ∀ s, Good s → Good (s.image p.symm)) (hp : ∀ v ∈ anchors, p v ∈ anchors) :
    ∀ v ∉ anchors, p v = v := by
  have he : anchors.image p = anchors := Finset.eq_of_subset_of_card_le
    (Finset.image_subset_iff.mpr hp) (by rw [Finset.card_image_of_injective _ p.injective])
  have ha (v) : p v ∈ anchors ↔ v ∈ anchors := by
    conv_lhs => rw [← he]
    constructor
    · intro hv
      obtain ⟨w, hw, he⟩ := Finset.mem_image.mp hv
      exact p.injective he ▸ hw
    · exact fun h ↦ Finset.mem_image_of_mem _ h
  intro v hv
  have hw : p v ∉ anchors := fun h ↦ hv ((ha _).mp h)
  let x : Label := ⟨v, hv⟩
  let y : Label := ⟨p v, hw⟩
  have hx : y.val ∈ marker x := marker_fixed p h h' ha x
  have hy : x.val ∈ marker y := by
    have hh := marker_fixed p.symm h' h
      (fun w ↦ by simpa only [Equiv.apply_symm_apply] using (ha (p.symm w)).symm) y
    change p.symm (p v) ∈ marker y at hh
    rwa [Equiv.symm_apply_apply] at hh
  by_contra hn
  have he : y ≠ x := fun ht ↦ hn (congrArg Subtype.val ht)
  exact (rank_strict hx he.symm).not_ge (rank_strict hy he).le

/-- Agreement on all six anchors determines an automorphism of the family. -/
theorem identity_of_good (p : Equiv.Perm X) (h : ∀ s, Good s → Good (s.image p))
    (h' : ∀ s, Good s → Good (s.image p.symm)) (ha : ∀ v ∈ anchors, p v = v) :
    ∀ v, p v = v :=
  fun v ↦ (em (v ∈ anchors)).elim (ha v) (identity_off p h h'
    (fun w hw ↦ by rwa [ha w hw]) v)

end TopologyByExample.PairAction
