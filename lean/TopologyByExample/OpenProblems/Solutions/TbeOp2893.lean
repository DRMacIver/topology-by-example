/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Solutions.TbeOp2893.Combinatorics

/-!
# Selections for `F_n(X)` and `[X]^{n+1}` give a selection for `F_{n+1}(X)`

We prove the problem `Opit2Ch01To17.GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne`
(Gutev–Nogura, *Open Problems in Topology II*, Chapter 17, Question 5): if a Hausdorff space `X`
has continuous Vietoris selections on the hyperspace `F_n(X)` of nonempty subsets with at most
`n` points and on the hyperspace `[X]^{n+1}` of subsets with exactly `n + 1` points, then it has
one on `F_{n+1}(X)`. This was proved by V. Gutev, *Selections and hyperspaces of finite sets*,
Topology Appl. 157 (2010), 83–89, for `n ≥ 2`. The argument below is written independently;
it works for every `n ≥ 1`, and the hypothesis that `X` is infinite is not used.

## Proof

Let `s` and `g` be the given selections. On sets with at most `n` points the new selection is
`s`. On an `(n + 1)`-point set `S` it is a point that is a *target of every contraction* of `S`
(see `TbeOp2893/Combinatorics.lean`): a contraction is a map sending `S` onto at most `n` points
compatibly with `s`, the way the points of `S` cluster near a set `T` with at most `n` points
whenever `S` is close to `T`. Such common targets exist (`exists_adm`); when every point of `S`
is one we take `g S`, and otherwise `s` of the set of common targets (`pick`).

Continuity at a set `T` with at most `n` points: choose disjoint open neighbourhoods of the points
of `T` on which `s` respects all subsets of `T`. Every `(n + 1)`-point set `S` close to `T` has
the map "which neighbourhood" as a contraction, and the chosen point lies in the neighbourhood
of `s T`. Continuity at an `(n + 1)`-point set `S`: the same neighbourhoods give a bijection
between `S` and any nearby `S'` which respects `s`, so the common targets correspond; continuity
of `g` handles the remaining case (`pick_map`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch01To17 (HasSymProdSelection HasExactNSelection
  ExactNSubsetSpace GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2893

variable {X : Type} [TopologicalSpace X]

/-- A Vietoris-open set containing a finite set `K` contains every closed set lying in the union
of suitable open neighbourhoods of the points of `K` and meeting each of them. -/
theorem vietoris_nhds_finset {𝒪 : Set (VietorisHyperspace X)} (h𝒪 : IsOpen 𝒪)
    {K : VietorisHyperspace X} (hK : K ∈ 𝒪) (A : Finset X) (hA : K.val = ↑A) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : VietorisHyperspace X, F.val ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, (F.val ∩ U a).Nonempty) → F ∈ 𝒪 := by
  classical
  have h : TopologicalSpace.GenerateOpen _ 𝒪 := h𝒪
  clear h𝒪
  revert hK
  induction h with
  | basic s hs =>
    intro hK
    rcases hs with ⟨V, hV, rfl⟩ | ⟨V, hV, rfl⟩
    · refine ⟨fun _ => V, fun a ha => ⟨hV, hK (by rw [hA]; exact ha)⟩, fun F hF _ => ?_⟩
      exact hF.trans (iUnion₂_subset fun _ _ => subset_rfl)
    · obtain ⟨k, hkK, hkV⟩ := hK
      have hkA : k ∈ A := by rw [hA] at hkK; exact hkK
      refine ⟨fun a => if a = k then V else univ, fun a _ => ?_, fun F _ hm => ?_⟩
      · by_cases hak : a = k
        · subst hak; simp [hV, hkV]
        · simp [hak]
      · simpa using hm k hkA
  | univ => exact fun _ => ⟨fun _ => univ, by simp, fun F _ _ => mem_univ F⟩
  | inter s t _ _ ihs iht =>
    intro hK
    obtain ⟨U₁, hU₁, h₁⟩ := ihs hK.1
    obtain ⟨U₂, hU₂, h₂⟩ := iht hK.2
    refine ⟨fun a => U₁ a ∩ U₂ a, fun a ha => ⟨(hU₁ a ha).1.inter (hU₂ a ha).1,
      (hU₁ a ha).2, (hU₂ a ha).2⟩, fun F hF hm => ⟨?_, ?_⟩⟩
    · exact h₁ F (hF.trans (iUnion₂_mono fun _ _ => inter_subset_left))
        fun a ha => (hm a ha).mono (inter_subset_inter_right _ inter_subset_left)
    · exact h₂ F (hF.trans (iUnion₂_mono fun _ _ => inter_subset_right))
        fun a ha => (hm a ha).mono (inter_subset_inter_right _ inter_subset_right)
  | sUnion S _ ih =>
    intro hK
    obtain ⟨s, hs, hKs⟩ := mem_sUnion.1 hK
    obtain ⟨U, hU, h⟩ := ih s hs hKs
    exact ⟨U, hU, fun F hF hm => mem_sUnion.2 ⟨s, hs, h F hF hm⟩⟩

/-- The local form of continuity of a map on a subspace of the Vietoris hyperspace, at a finite
set. -/
theorem local_of_continuous {P : VietorisHyperspace X → Prop} {φ : {K // P K} → X}
    (hφ : Continuous φ) (K : {K // P K}) (A : Finset X) (hA : K.val.val = ↑A) {W : Set X}
    (hW : IsOpen W) (hK : φ K ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : {K // P K}, F.val.val ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, (F.val.val ∩ U a).Nonempty) → φ F ∈ W := by
  obtain ⟨𝒪, h𝒪, hpre⟩ := isOpen_induced_iff.1 (hW.preimage hφ)
  have hK𝒪 : K ∈ Subtype.val ⁻¹' 𝒪 := by rw [hpre]; exact hK
  obtain ⟨U, hU, h⟩ := vietoris_nhds_finset h𝒪 hK𝒪 A hA
  refine ⟨U, hU, fun F hF hm => ?_⟩
  have : F ∈ Subtype.val ⁻¹' 𝒪 := h F.val hF hm
  rw [hpre] at this
  exact this

section Finsets

variable [T2Space X] [Nonempty X] {n : ℕ}

/-- A nonempty finite set as a point of the hyperspace. -/
def vh (A : Finset X) (hA : A.Nonempty) : VietorisHyperspace X :=
  ⟨↑A, A.finite_toSet.isClosed, Finset.coe_nonempty.2 hA⟩

/-- The selection `s` on `F_n(X)`, read on finite sets. -/
def selF (s : SymmetricProductSpace X n → X) (A : Finset X) : X :=
  if h : A.Nonempty ∧ A.card ≤ n then
    s ⟨vh A h.1, A.finite_toSet, (Set.ncard_coe_finset A).le.trans h.2⟩
  else Classical.arbitrary X

/-- The selection `g` on `[X]^{n+1}`, read on finite sets. -/
def gF (g : ExactNSubsetSpace X (n + 1) → X) (A : Finset X) : X :=
  if h : A.Nonempty ∧ A.card = n + 1 then
    g ⟨vh A h.1, A.finite_toSet, (Set.ncard_coe_finset A).trans h.2⟩
  else Classical.arbitrary X

variable {s : SymmetricProductSpace X n → X} {g : ExactNSubsetSpace X (n + 1) → X}

theorem selF_mem (hsm : ∀ F, s F ∈ F.val.val) {A : Finset X} (hA : A.Nonempty)
    (hc : A.card ≤ n) : selF s A ∈ A := by
  unfold selF
  rw [dite_eq_left ⟨hA, hc⟩]
  have h := hsm ⟨vh A hA, A.finite_toSet, (Set.ncard_coe_finset A).le.trans hc⟩
  exact Finset.mem_coe.1 h

theorem gF_mem (hgm : ∀ F, g F ∈ F.val.val) {A : Finset X} (hA : A.Nonempty)
    (hc : A.card = n + 1) : gF g A ∈ A := by
  unfold gF
  rw [dite_eq_left ⟨hA, hc⟩]
  have h := hgm ⟨vh A hA, A.finite_toSet, (Set.ncard_coe_finset A).trans hc⟩
  exact Finset.mem_coe.1 h

/-- The local form of continuity of `s` at a finite set. -/
theorem selF_local (hs : Continuous s) {A : Finset X} (hA : A.Nonempty) (hc : A.card ≤ n)
    {W : Set X} (hW : IsOpen W) (hAW : selF s A ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : Finset X, F.Nonempty → F.card ≤ n → ↑F ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ U a) → selF s F ∈ W := by
  unfold selF at hAW
  rw [dite_eq_left ⟨hA, hc⟩] at hAW
  obtain ⟨U, hU, h⟩ := local_of_continuous (P := fun K => K.val.Finite ∧ K.val.ncard ≤ n)
    (φ := s) hs _ A rfl hW hAW
  refine ⟨U, hU, fun F hF hFc hcov hm => ?_⟩
  unfold selF
  rw [dite_eq_left ⟨hF, hFc⟩]
  exact h _ hcov fun a ha => by
    obtain ⟨x, hx, hxU⟩ := hm a ha
    exact ⟨x, Finset.mem_coe.2 hx, hxU⟩

/-- The local form of continuity of `g` at a finite set. -/
theorem gF_local (hg : Continuous g) {A : Finset X} (hA : A.Nonempty) (hc : A.card = n + 1)
    {W : Set X} (hW : IsOpen W) (hAW : gF g A ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : Finset X, F.card = n + 1 → ↑F ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ U a) → gF g F ∈ W := by
  unfold gF at hAW
  rw [dite_eq_left ⟨hA, hc⟩] at hAW
  obtain ⟨U, hU, h⟩ := local_of_continuous (P := fun K => K.val.Finite ∧ K.val.ncard = n + 1)
    (φ := g) hg _ A rfl hW hAW
  refine ⟨U, hU, fun F hFc hcov hm => ?_⟩
  have hF : F.Nonempty := Finset.card_pos.1 (by omega)
  unfold gF
  rw [dite_eq_left ⟨hF, hFc⟩]
  exact h _ hcov fun a ha => by
    obtain ⟨x, hx, hxU⟩ := hm a ha
    exact ⟨x, Finset.mem_coe.2 hx, hxU⟩

variable [DecidableEq X]

/-- The new selection, on finite sets with at most `n + 1` points. -/
def Hfin (s : SymmetricProductSpace X n → X) (g : ExactNSubsetSpace X (n + 1) → X)
    (A : Finset X) : X :=
  if A.card ≤ n then selF s A else pick (selF s) n A (gF g A)

theorem Hfin_mem (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) (hgm : ∀ F, g F ∈ F.val.val)
    {A : Finset X} (hA : A.Nonempty) (hc : A.card ≤ n + 1) : Hfin s g A ∈ A := by
  unfold Hfin
  split_ifs with h
  · exact selF_mem hsm hA h
  · have hc' : A.card = n + 1 := by omega
    exact adm_subset _ _ _ (pick_mem_adm hn hc' (fun B _ hB hBc => selF_mem hsm hB hBc)
      (gF_mem hgm hA hc'))

/-- The local form of continuity of the new selection at a finite set. -/
theorem Hfin_local (hn : 1 ≤ n) (hs : Continuous s) (hsm : ∀ F, s F ∈ F.val.val)
    (hg : Continuous g) (hgm : ∀ F, g F ∈ F.val.val) {A : Finset X} (hA : A.Nonempty)
    (hAc : A.card ≤ n + 1) {W : Set X} (hW : IsOpen W) (hAW : Hfin s g A ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : Finset X, F.Nonempty → F.card ≤ n + 1 → ↑F ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ U a) → Hfin s g F ∈ W := by
  classical
  set HA := Hfin s g A with hHA_def
  have hHA : HA ∈ A := Hfin_mem hn hsm hgm hA hAc
  obtain ⟨D, hD, hDdisj⟩ := (A.finite_toSet).t2_separation
  -- shrink the neighbourhood of the chosen point into `W`
  set D' : X → Set X := fun a => if a = HA then D a ∩ W else D a with hD'_def
  have hD'o : ∀ a, IsOpen (D' a) := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact (hD a).2.inter hW
    · simp only [hD'_def, ite_eq_right h]; exact (hD a).2
  have hD'm : ∀ a, a ∈ D' a := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact ⟨(hD a).1, h ▸ hAW⟩
    · simp only [hD'_def, ite_eq_right h]; exact (hD a).1
  have hD'D : ∀ a, D' a ⊆ D a := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact inter_subset_left
    · simp only [hD'_def, ite_eq_right h]; exact subset_rfl
  have hD'W : D' HA ⊆ W := by simp only [hD'_def, ite_eq_left rfl]; exact inter_subset_right
  -- neighbourhoods from the continuity of `s` at the subsets of `A`
  choose! V hV using fun B (hB : B ⊆ A ∧ B.Nonempty ∧ B.card ≤ n) =>
    selF_local hs hB.2.1 hB.2.2 (hD'o (selF s B)) (hD'm (selF s B))
  -- neighbourhoods from the continuity of `g` at `A`
  obtain ⟨Vg, hVg, hVg'⟩ : ∃ Vg : X → Set X, (∀ a ∈ A, IsOpen (Vg a) ∧ a ∈ Vg a) ∧
      (A.card = n + 1 → ∀ F : Finset X, F.card = n + 1 → ↑F ⊆ ⋃ a ∈ A, Vg a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ Vg a) → gF g F ∈ D' (gF g A)) := by
    by_cases hA1 : A.card = n + 1
    · obtain ⟨U, hU, h⟩ := gF_local hg hA hA1 (hD'o (gF g A)) (hD'm (gF g A))
      exact ⟨U, hU, fun _ => h⟩
    · exact ⟨fun _ => univ, fun _ _ => ⟨isOpen_univ, mem_univ _⟩, fun h => absurd h hA1⟩
  set 𝔅 : X → Finset (Finset X) := fun a =>
    A.powerset.filter fun B => B.Nonempty ∧ B.card ≤ n ∧ a ∈ B with h𝔅
  have h𝔅mem : ∀ a B, B ∈ 𝔅 a ↔ (B ⊆ A ∧ B.Nonempty ∧ B.card ≤ n) ∧ a ∈ B := by
    intro a B
    simp only [h𝔅, Finset.mem_filter, Finset.mem_powerset]
    tauto
  set U : X → Set X := fun a => D' a ∩ Vg a ∩ ⋂ B ∈ 𝔅 a, V B a with hU_def
  have hUD : ∀ a, U a ⊆ D a := fun a =>
    inter_subset_left.trans (inter_subset_left.trans (hD'D a))
  have hUD' : ∀ a, U a ⊆ D' a := fun a => inter_subset_left.trans inter_subset_left
  have hUVg : ∀ a, U a ⊆ Vg a := fun a => inter_subset_left.trans inter_subset_right
  have hUV : ∀ a B, B ⊆ A → B.Nonempty → B.card ≤ n → a ∈ B → U a ⊆ V B a :=
    fun a B h1 h2 h3 h4 => inter_subset_right.trans
      (biInter_subset_of_mem ((h𝔅mem a B).2 ⟨⟨h1, h2, h3⟩, h4⟩))
  refine ⟨U, fun a ha => ⟨?_, ?_⟩, ?_⟩
  · refine ((hD'o a).inter (hVg a ha).1).inter (isOpen_biInter_finset fun B hB => ?_)
    obtain ⟨hB, haB⟩ := (h𝔅mem a B).1 hB
    exact ((hV B hB).1 a haB).1
  · refine ⟨⟨hD'm a, (hVg a ha).2⟩, mem_iInter₂.2 fun B hB => ?_⟩
    obtain ⟨hB, haB⟩ := (h𝔅mem a B).1 hB
    exact ((hV B hB).1 a haB).2
  intro F hF hFc hcov hmeet
  -- the cluster map
  set ρ : X → X := fun x => if h : ∃ a ∈ A, x ∈ D a then h.choose else x with hρ_def
  have hρ : ∀ a ∈ A, ∀ x ∈ D a, ρ x = a := by
    intro a ha x hx
    have h : ∃ a ∈ A, x ∈ D a := ⟨a, ha, hx⟩
    simp only [hρ_def, dite_eq_left h]
    obtain ⟨hcA, hxc⟩ := h.choose_spec
    by_contra hne
    exact Set.disjoint_left.1 (hDdisj (Finset.mem_coe.2 hcA) (Finset.mem_coe.2 ha) hne) hxc hx
  have hρF : ∀ x ∈ F, ρ x ∈ A ∧ x ∈ U (ρ x) := by
    intro x hx
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hcov (Finset.mem_coe.2 hx))
    rw [hρ a ha x (hUD a hxa)]
    exact ⟨ha, hxa⟩
  have himg : F.image ρ = A := by
    apply Finset.Subset.antisymm
    · intro v hv
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hv
      exact (hρF x hx).1
    · intro a ha
      obtain ⟨x, hx, hxU⟩ := hmeet a ha
      exact Finset.mem_image.2 ⟨x, hx, hρ a ha x (hUD a hxU)⟩
  have hsel : ∀ G ⊆ F, G.Nonempty → G.card ≤ n → selF s G ∈ G :=
    fun G _ hG hGc => selF_mem hsm hG hGc
  have hom : ∀ G ⊆ F, G.Nonempty → G.card ≤ n → ρ (selF s G) = selF s (G.image ρ) := by
    intro G hGF hG hGc
    set B := G.image ρ with hB_def
    have hBA : B ⊆ A := himg ▸ Finset.image_subset_image hGF
    have hBne : B.Nonempty := hG.image ρ
    have hBc : B.card ≤ n := Finset.card_image_le.trans hGc
    have hBmem : selF s B ∈ B := selF_mem hsm hBne hBc
    have hin : selF s G ∈ D' (selF s B) := by
      refine (hV B ⟨hBA, hBne, hBc⟩).2 G hG hGc ?_ ?_
      · intro x hx
        have hxF := hGF (Finset.mem_coe.1 hx)
        have hxB : ρ x ∈ B := Finset.mem_image_of_mem ρ (Finset.mem_coe.1 hx)
        exact mem_iUnion₂.2 ⟨ρ x, hxB,
          hUV (ρ x) B hBA hBne hBc hxB (hρF x hxF).2⟩
      · intro b hb
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hb
        exact ⟨x, hx, hUV (ρ x) B hBA hBne hBc hb (hρF x (hGF hx)).2⟩
    exact hρ _ (hBA hBmem) _ (hD'D _ hin)
  have hfin : ∀ z ∈ F, ρ z = HA → z ∈ W := by
    intro z hz h
    have := hUD' _ (hρF z hz).2
    rw [h] at this
    exact hD'W this
  have hFmem : Hfin s g F ∈ F := Hfin_mem hn hsm hgm hF hFc
  refine hfin _ hFmem ?_
  by_cases hAn : A.card ≤ n
  · have hHAeq : HA = selF s A := by simp only [hHA_def, Hfin, ite_eq_left hAn]
    rw [hHAeq]
    by_cases hFn : F.card ≤ n
    · simp only [Hfin, ite_eq_left hFn]
      rw [hom F subset_rfl hF hFn, himg]
    · have hF1 : F.card = n + 1 := by omega
      simp only [Hfin, ite_eq_right hFn]
      have hmem := pick_mem_adm hn hF1 hsel (gF_mem hgm hF hF1) (sel := selF s)
      have hcon : IsContraction (selF s) n F ρ := by
        refine ⟨by rw [himg]; exact hAn, ?_⟩
        intro G₁ h₁ G₂ h₂ hG₁ hG₂ hc₁ hc₂ hi
        rw [hom G₁ h₁ hG₁ hc₁, hom G₂ h₂ hG₂ hc₂, hi]
      obtain ⟨T, hTF, hTi, hTc⟩ := exists_transversal F ρ
      have hTc' : T.card ≤ n := hTc.trans (by rw [himg]; exact hAn)
      have hTne : T.Nonempty := nonempty_of_image_eq hF hTi
      rw [((mem_adm.1 hmem).2 ρ hcon).2 T hTF hTc' hTi, hom T hTF hTne hTc', hTi, himg]
  · have hA1 : A.card = n + 1 := by omega
    have hHAeq : HA = pick (selF s) n A (gF g A) := by simp only [hHA_def, Hfin, ite_eq_right hAn]
    rw [hHAeq]
    have hF1 : F.card = n + 1 := by
      have := Finset.card_image_le (s := F) (f := ρ)
      rw [himg] at this
      omega
    have hFn : ¬ F.card ≤ n := by omega
    simp only [Hfin, ite_eq_right hFn]
    have hinj : Set.InjOn ρ F := Finset.card_image_iff.1 (by rw [himg, hA1, hF1])
    rw [pick_map hn hF1 hinj himg hom hsel]
    congr 1
    have hgin : gF g F ∈ D' (gF g A) := by
      refine hVg' hA1 F hF1 ?_ ?_
      · intro x hx
        have hxF := Finset.mem_coe.1 hx
        exact mem_iUnion₂.2 ⟨ρ x, (hρF x hxF).1, hUVg _ (hρF x hxF).2⟩
      · intro a ha
        obtain ⟨x, hx, hxU⟩ := hmeet a ha
        exact ⟨x, hx, hUVg a hxU⟩
    exact hρ _ (gF_mem hgm hA hA1) _ (hD'D _ hgin)

end Finsets

section Selection

variable {n : ℕ}

/-- The finite set underlying a point of `F_{n+1}(X)`. -/
def toFin (K : SymmetricProductSpace X (n + 1)) : Finset X := K.prop.1.toFinset

theorem coe_toFin (K : SymmetricProductSpace X (n + 1)) : (↑(toFin K) : Set X) = K.val.val :=
  K.prop.1.coe_toFinset

theorem toFin_nonempty (K : SymmetricProductSpace X (n + 1)) : (toFin K).Nonempty :=
  K.prop.1.toFinset_nonempty.2 K.val.prop.2

theorem toFin_card (K : SymmetricProductSpace X (n + 1)) : (toFin K).card ≤ n + 1 := by
  have h := K.prop.2
  rw [Set.ncard_eq_toFinset_card _ K.prop.1] at h
  exact h

variable [T2Space X] [Nonempty X] [DecidableEq X]

/-- The new selection on `F_{n+1}(X)`. -/
def H (s : SymmetricProductSpace X n → X) (g : ExactNSubsetSpace X (n + 1) → X)
    (K : SymmetricProductSpace X (n + 1)) : X :=
  Hfin s g (toFin K)

variable {s : SymmetricProductSpace X n → X} {g : ExactNSubsetSpace X (n + 1) → X}

theorem H_mem (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) (hgm : ∀ F, g F ∈ F.val.val)
    (K : SymmetricProductSpace X (n + 1)) : H s g K ∈ K.val.val := by
  rw [← coe_toFin]
  exact Finset.mem_coe.2 (Hfin_mem hn hsm hgm (toFin_nonempty K) (toFin_card K))

theorem continuous_H (hn : 1 ≤ n) (hs : Continuous s) (hsm : ∀ F, s F ∈ F.val.val)
    (hg : Continuous g) (hgm : ∀ F, g F ∈ F.val.val) : Continuous (H s g) := by
  classical
  refine continuous_iff_continuousAt.2 fun K => ?_
  rw [ContinuousAt, (nhds_basis_opens _).tendsto_right_iff]
  rintro W ⟨hKW, hW⟩
  obtain ⟨U, hU, h⟩ := Hfin_local hn hs hsm hg hgm (toFin_nonempty K) (toFin_card K) hW hKW
  set A := toFin K with hA_def
  set 𝒪 : Set (VietorisHyperspace X) :=
    {F | F.val ⊆ ⋃ a ∈ A, U a} ∩ ⋂ a ∈ A, {F | (F.val ∩ U a).Nonempty} with h𝒪_def
  have h𝒪 : IsOpen 𝒪 := by
    refine IsOpen.inter ?_ (isOpen_biInter_finset fun a ha => ?_)
    · exact TopologicalSpace.isOpen_generateFrom_of_mem
        (Or.inl ⟨_, isOpen_biUnion fun a ha => (hU a ha).1, rfl⟩)
    · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨_, (hU a ha).1, rfl⟩)
  have hK𝒪 : K.val ∈ 𝒪 := by
    refine ⟨fun x hx => ?_, mem_iInter₂.2 fun a ha => ?_⟩
    · have hxA : x ∈ A := by rw [← Finset.mem_coe, hA_def, coe_toFin]; exact hx
      exact mem_iUnion₂.2 ⟨x, hxA, (hU x hxA).2⟩
    · have haK : a ∈ K.val.val := by rw [← coe_toFin, ← hA_def]; exact ha
      exact ⟨a, haK, (hU a ha).2⟩
  refine Filter.mem_of_superset ((h𝒪.preimage continuous_subtypeVal).mem_nhds hK𝒪) ?_
  intro F hF
  obtain ⟨hFcov, hFmeet⟩ := hF
  refine h (toFin F) (toFin_nonempty F) (toFin_card F) ?_ fun a ha => ?_
  · rw [coe_toFin]; exact hFcov
  · obtain ⟨x, hxF, hxU⟩ := mem_iInter₂.1 hFmeet a ha
    exact ⟨x, by rw [← Finset.mem_coe, coe_toFin]; exact hxF, hxU⟩

end Selection

/-- **Gutev–Nogura, Question 5, answered.** If an infinite Hausdorff space has continuous
selections on `F_n(X)` and on `[X]^{n+1}` for some `n ≥ 3`, then it has one on `F_{n+1}(X)`. -/
theorem proved : GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne := by
  intro X _ n hinf hT2 hn ⟨s, hs, hsm⟩ ⟨g, hg, hgm⟩
  have : Nonempty X := hinf.nonempty
  classical
  exact ⟨H s g, continuous_H (by omega) hs hsm hg hgm, H_mem (by omega) hsm hgm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2893
