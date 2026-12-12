/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KannanColors

/-!
# Separation in the Kannan–Rajagopalan–Hart space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

/-- Recover an actual point from a view on an odd layer. -/
def View.point (i : ℤ) : View → Space
  | .node x => pt i x
  | .near s x => pt (adj i (!s)) x

/-- Put a specified trace on layer i and lift it to the two adjacent layers. -/
def shade (i : ℤ) (A : Set Node) : Set Space := {x | match x with
  | pt j y => (j % 2 = 1 ∧ (j = i → y ∈ A)) ∨
      ∃ s, j = adj i (!s) ∧ y ∈ liftSet j s A
  | _ => False}

theorem shade_open {i : ℤ} {A : Set Node} (hi : i % 2 = 1) (ha : TreeOpen i A) :
    IsOpen (shade i A) := by
  apply open_iff.mpr
  constructor
  · intro j x h
    rcases h with ⟨hj, hx⟩ | ⟨s, hj, hx⟩
    · by_cases he : j = i
      · subst j
        exact (ha x (hx rfl)).mono fun _ hd ↦ Or.inl ⟨hi, fun _ ↦ hd⟩
      exact Eventually.of_forall fun _ ↦ Or.inl ⟨hj, fun e ↦ (he e).elim⟩
    exact (lift_open j s A x hx).mono fun _ hd ↦ Or.inr ⟨s, hj, hd⟩
  · intro j hj x hx h s
    rcases h with ⟨h', _⟩ | ⟨t, ht, h'⟩
    · omega
    have ho : adj j s % 2 = 1 := by unfold adj; split <;> omega
    by_cases he : adj j s = i
    · have hst : s = t := by cases s <;> cases t <;> simp [adj] at ht he ⊢ <;> omega
      subst t
      exact ((lift_nonroot hx).mp h').mono fun b hb y hy ↦ Or.inl ⟨ho, fun _ ↦ hb y hy⟩
    exact Eventually.of_forall fun _ _ _ ↦ Or.inl ⟨ho, fun e ↦ (he e).elim⟩
  · exact False.elim
  · exact False.elim

theorem shade_trace {i : ℤ} {A : Set Node} {x : Node} (h : pt i x ∈ shade i A) : x ∈ A := by
  rcases h with ⟨_, h⟩ | ⟨s, he, _⟩
  · exact h rfl
  cases s <;> simp [adj] at he; omega

private theorem shade_mem {i : ℤ} {A : Set Node} {v : View}
    (hi : i % 2 = 1) (h : View.sees i A v) : View.point i v ∈ shade i A := by
  cases v with
  | node x => exact Or.inl ⟨hi, fun _ ↦ h⟩
  | near s x => exact Or.inr ⟨s, rfl, h⟩

/-- A neighbourhood meeting only finitely many layers. -/
theorem narrow (i : ℤ) (x : Node) :
    ∃ U ∈ 𝓝 (pt i x), ∀ j y, pt j y ∈ U → j = i - 1 ∨ j = i ∨ j = i + 1 := by
  by_cases hi : i % 2 = 0
  · exact ⟨_, (band_open hi).mem_nhds (show i - 1 ≤ i ∧ i ≤ i + 1 by omega),
      fun j _ (h : i - 1 ≤ j ∧ j ≤ i + 1) ↦ by omega⟩
  exact ⟨_, (odd_open (i := i) (by omega)).mem_nhds (mem_range_self x),
    fun j _ h ↦ Or.inr (Or.inl (in_layer.mp h).symm)⟩

private theorem possible {i j : ℤ} {x : Node} (hi : i % 2 = 1)
    (h : pt j x ∈ closure (layer i)) : ∃ v, View.point i v = pt j x := by
  by_cases hj : j % 2 = 1
  · obtain ⟨_, hy, ⟨y, rfl⟩⟩ :=
      mem_closure_iff.mp h _ (odd_open hj) (mem_range_self x)
    rw [in_layer.mp hy]
    exact ⟨.node x, rfl⟩
  obtain ⟨U, hu, hb⟩ := narrow j x
  obtain ⟨_, hy, ⟨y, rfl⟩⟩ := mem_closure_iff_nhds.mp h _ hu
  rcases hb i y hy with he | he | he
  · exact ⟨.near true x, by simp [View.point, adj]; omega⟩
  · omega
  · exact ⟨.near false x, by simp [View.point, adj]; omega⟩

private theorem avoid {i j k : ℤ} {x y : Node} (hi : i % 2 = 1)
    (hne : pt j x ≠ pt k y) : (layer i)ᶜ ∈ 𝓝 (pt j x) ⊓ 𝓝 (pt k y) := by
  by_cases hx : pt j x ∈ closure (layer i)
  · by_cases hy : pt k y ∈ closure (layer i)
    · obtain ⟨v, hv⟩ := possible hi hx
      obtain ⟨w, hw⟩ := possible hi hy
      have hn : v ≠ w := fun e ↦ hne (hv.symm.trans (e ▸ hw))
      obtain ⟨A, ha, hb, h1, h2⟩ := View.sep i hn
      rw [← hv, ← hw]
      refine mem_of_superset (inter_mem
        (mem_inf_of_left ((shade_open hi ha).mem_nhds (shade_mem hi h1)))
        (mem_inf_of_right ((shade_open hi hb).mem_nhds (shade_mem hi h2)))) ?_
      rintro _ ⟨a, b⟩ ⟨z, rfl⟩
      exact shade_trace b (shade_trace a)
    exact mem_inf_of_right (not_not.mp (mt mem_closure_iff_frequently.mpr hy))
  exact mem_inf_of_left (not_not.mp (mt mem_closure_iff_frequently.mpr hx))

theorem odd_meets {U : Set Space} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ i : ℤ, i % 2 = 1 ∧ ∃ x, pt i x ∈ U := by
  have h : ∃ i x, pt i x ∈ U := by
    obtain ⟨a, ha⟩ := hne
    cases a with
    | pt i x => exact ⟨_, _, ha⟩
    | bot =>
      obtain ⟨i, hi⟩ := ((open_iff.mp ho).lower ha).exists
      exact ⟨i, [], hi []⟩
    | top =>
      obtain ⟨i, hi⟩ := ((open_iff.mp ho).upper ha).exists
      exact ⟨i, [], hi []⟩
  obtain ⟨i, x, hx⟩ := h
  by_cases hi : i % 2 = 1
  · exact ⟨i, hi, x, hx⟩
  obtain ⟨d, hd⟩ := ((open_iff.mp ho).tree i x hx).exists
  obtain ⟨b, hb⟩ := ((open_iff.mp ho).bridge i (by omega) (d :: x) (by simp) hd false).exists
  exact ⟨adj i false, by simp [adj]; omega, _, hb _ (List.suffix_refl _)⟩

private theorem pair {i j : ℤ} {x y : Node} (hne : pt i x ≠ pt j y) :
    Disjoint (𝓝 (pt i x)) (𝓝 (pt j y)) := by
  let F := 𝓝 (pt i x) ⊓ 𝓝 (pt j y)
  have h (k : ℤ) : {z | k % 2 = 1 → z ∉ layer k} ∈ F := by
    by_cases hk : k % 2 = 1
    · exact mem_of_superset (avoid hk hne) fun _ h _ ↦ h
    exact univ_mem' fun _ e ↦ (hk e).elim
  obtain ⟨U, hu, hb⟩ := narrow i x
  have hz := inter_mem (mem_inf_of_left (g := 𝓝 (pt j y)) hu)
    (inter_mem (h (i - 1)) (inter_mem (h i) (h (i + 1))))
  obtain ⟨A, ha, B, hb', he⟩ := mem_inf_iff.mp hz
  rw [disjoint_iff]
  by_contra hn
  have hf : F.NeBot := ⟨hn⟩
  have hs : (interior A ∩ interior B).Nonempty :=
    nonempty_of_mem (show _ ∈ F from inter_mem (mem_inf_of_left (interior_mem_nhds.mpr ha))
      (mem_inf_of_right (interior_mem_nhds.mpr hb')))
  obtain ⟨k, hk, z, hz⟩ := odd_meets (isOpen_interior.inter isOpen_interior) hs
  have hz' : pt k z ∈ A ∩ B := ⟨interior_subset hz.1, interior_subset hz.2⟩
  rw [← he] at hz'
  obtain ⟨hu, hl, hm, hr⟩ := hz'
  rcases hb k z hu with rfl | rfl | rfl
  · exact hl hk (mem_range_self z)
  · exact hm hk (mem_range_self z)
  · exact hr hk (mem_range_self z)

private theorem cut_ends (k : ℤ) (hk : k % 2 = 1) {a b : Space}
    (ha : a ∈ block (· ≤ k) True False) (hb : b ∈ block (k + 2 ≤ ·) False True) :
    Disjoint (𝓝 a) (𝓝 b) := by
  refine Filter.disjoint_iff.mpr ⟨_, (lower_open hk).mem_nhds ha, _,
    (upper_open (by omega)).mem_nhds hb, ?_⟩
  rw [disjoint_left]
  intro x h h'
  cases x with
  | bot => exact h'
  | top => exact h
  | pt j y =>
    change j ≤ k at h
    change k + 2 ≤ j at h'
    omega

private theorem below (i : ℤ) (x : Node) : Disjoint (𝓝 bot) (𝓝 (pt i x)) := by
  apply cut_ends (a := bot) (b := pt i x) (2 * min i 0 - 3) (by omega) trivial
  change 2 * min i 0 - 3 + 2 ≤ i
  omega

private theorem above (i : ℤ) (x : Node) : Disjoint (𝓝 (pt i x)) (𝓝 top) := by
  apply cut_ends (a := pt i x) (b := top) (2 * max i 0 + 1) (by omega) _ trivial
  change i ≤ 2 * max i 0 + 1
  omega

instance : T2Space Space := by
  rw [t2Space_iff_disjoint_nhds]
  intro a b h
  have h' : Disjoint (𝓝 bot) (𝓝 top) := cut_ends 1 (by decide) trivial trivial
  cases a <;> cases b
  · exact (h rfl).elim
  · exact h'
  · exact below _ _
  · exact h'.symm
  · exact (h rfl).elim
  · exact (above _ _).symm
  · exact (below _ _).symm
  · exact above _ _
  · exact pair h

end TopologyByExample.Kannan
