/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiStrategy
public import TopologyByExample.Operators.SparseTwin001

/-!
# Convergent play on the open and closed extensions

Split the space into an open piece and a closed piece so that every point of
the open piece specializes to every point of the closed piece. Start with
the closed piece's strategy. When a mark first enters the open piece, play
there from then on. If all marks stay in the closed piece, its limit still
works since all its neighbourhoods contain the open piece.

The strategy shift is adapted from `Operators.ChoquetTransfers`, written by
Codex under the direction of Evgenii Pavlov.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter Function

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private def initial {A : Type*} (p : ℕ → A) (n : ℕ) : Fin n → A := fun i ↦ p i

/-- Play in the copy of X, allowing extra points in the replies if they specialize
to every point of that copy. -/
private theorem piece {f : X → Z} (hf : IsEmbedding f) (E : Set Z)
    (he : ∀ x, E ∈ 𝓝 (f x)) (hs : ∀ z ∈ E, z ∉ range f → ∀ x, z ⤳ f x)
    (h : ConvergentlyStronglyChoquetSpace X) :
    ∃ V : (n : ℕ) → (Fin n → Z × Set Z) → Z × Set Z → Set Z,
      (∀ n t p, p.1 ∈ range f → p.2 ∈ 𝓝 p.1 →
        V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2 ∧ V n t p ⊆ E) ∧
      ∀ p : ℕ → Z × Set Z, (∀ n, (p n).1 ∈ range f) → (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
        (∀ n, (p (n + 1)).2 ⊆ V n (initial p n) (p n)) →
        ∃ z, (∀ n, z ∈ (p n).2) ∧ ∀ U ∈ 𝓝 z, ∃ n, (p n).2 ⊆ U := by
  rcases isEmpty_or_nonempty X with hX | hX
  · refine ⟨fun _ _ _ ↦ ∅, ?_, ?_⟩
    · rintro n t p ⟨x, _⟩
      exact isEmptyElim x
    intro p hp
    obtain ⟨x, _⟩ := hp 0
    exact isEmptyElim x
  obtain ⟨V, hv, hw⟩ := h
  let F (p : Z × Set Z) := (invFun f p.1, f ⁻¹' p.2)
  have hF (p : Z × Set Z) (hp : p.1 ∈ range f) : f (F p).1 = p.1 := invFun_eq hp
  have hm (p : Z × Set Z) (hp : p.1 ∈ range f) (hu : p.2 ∈ 𝓝 p.1) : (F p).2 ∈ 𝓝 (F p).1 :=
    hf.continuous.continuousAt.preimage_mem_nhds ((hF p hp).symm ▸ hu)
  let R (n : ℕ) (t : Fin n → Z × Set Z) (p : Z × Set Z) :=
    (p.2 ∩ E) ∩ {z | ∀ x, f x = z → x ∈ V n (F ∘ t) (F p)}
  refine ⟨R, fun n t p hp hu ↦ ?_, fun p hp hu hr ↦ ?_⟩
  · refine ⟨inter_mem (inter_mem hu (hF p hp ▸ he _)) ?_,
      fun _ hz ↦ hz.1.1, fun _ hz ↦ hz.1.2⟩
    have ha := (hv n (F ∘ t) (F p) (hm p hp hu)).1
    rw [hf.isInducing.nhds_eq_comap, hF p hp] at ha
    obtain ⟨W, hW, hsub⟩ := mem_comap.mp ha
    exact mem_of_superset hW fun _ hy x hx ↦ hsub (show f x ∈ W from hx.symm ▸ hy)
  obtain ⟨x, hx, hb⟩ := hw (F ∘ p) (fun n ↦ hm _ (hp n) (hu n))
    (fun n y hy ↦ (hr n hy).2 y rfl)
  refine ⟨f x, fun n ↦ hx n, fun U hU ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb _ (hf.continuous.continuousAt.preimage_mem_nhds hU)
  refine ⟨n + 1, fun z hz ↦ ?_⟩
  by_cases hmem : z ∈ range f
  · obtain ⟨y, rfl⟩ := hmem
    exact hn ((hv n (F ∘ initial p n) _ (hm _ (hp n) (hu n))).2 ((hr n hz).2 y rfl))
  exact mem_of_mem_nhds (hs z (hr n hz).1.2 hmem x hU)

/-- Convergent play on two complementary pieces when the open piece
specializes to the entire closed piece. -/
theorem of_specializing_pieces {f : X → Z} {g : Y → Z}
    (hf : IsOpenEmbedding f) (hg : IsEmbedding g) (hc : (range f)ᶜ = range g)
    (hs : ∀ x y, f x ⤳ g y) (h : ConvergentlyStronglyChoquetSpace X)
    (k : ConvergentlyStronglyChoquetSpace Y) : ConvergentlyStronglyChoquetSpace Z := by
  classical
  obtain ⟨V, hv, hw⟩ := piece hf.isEmbedding (range f)
    (fun x ↦ hf.isOpen_range.mem_nhds (mem_range_self x)) (fun _ hz hn ↦ (hn hz).elim) h
  have other (z : Z) : z ∉ range f ↔ z ∈ range g := by rw [← hc]; rfl
  have hs' (z) (_ : z ∈ univ) (hz : z ∉ range g) (y) : z ⤳ g y := by
    obtain ⟨x, rfl⟩ := not_not.mp (mt (other z).mp hz)
    exact hs x y
  obtain ⟨W, hw', hz⟩ := piece hg univ (fun _ ↦ univ_mem) hs' k
  let first (n : ℕ) (t : Fin n → Z × Set Z) :=
    Nat.find (show ∃ i, i = n ∨ ∃ hi : i < n, (t ⟨i, hi⟩).1 ∈ range f from
      ⟨n, Or.inl rfl⟩)
  let H (n : ℕ) (t : Fin n → Z × Set Z) (p : Z × Set Z) :=
    if p.1 ∈ range f then
      V (n - first n t) (fun i ↦ t ⟨first n t + i, by omega⟩) p
    else W n t p
  have legal (n t p) (hp : p.2 ∈ 𝓝 p.1) :
      H n t p ∈ 𝓝 p.1 ∧ H n t p ⊆ p.2 ∧ (p.1 ∈ range f → H n t p ⊆ range f) := by
    unfold H
    split
    · obtain ⟨ha, hsub, hr⟩ := hv (n - first n t) (fun i ↦ t ⟨first n t + i, by omega⟩)
        p (by assumption) hp
      exact ⟨ha, hsub, fun _ ↦ hr⟩
    · obtain ⟨ha, hsub, _⟩ := hw' n t p ((other _).mp (by assumption)) hp
      exact ⟨ha, hsub, fun h ↦ by contradiction⟩
  refine ⟨H, fun n t p hp ↦ ⟨(legal n t p hp).1, (legal n t p hp).2.1⟩,
    fun p hp hr ↦ ?_⟩
  by_cases hex : ∃ n, (p n).1 ∈ range f
  · let m := Nat.find hex
    have hm : (p m).1 ∈ range f := Nat.find_spec hex
    have hall (n : ℕ) : (p (m + n)).1 ∈ range f := by
      induction n with
      | zero => exact hm
      | succ n ih =>
        exact (legal (m + n) (initial p (m + n)) _ (hp (m + n))).2.2 ih
          (hr _ (mem_of_mem_nhds (hp _)))
    have hfirst (n : ℕ) : first (m + n) (initial p (m + n)) = m := by
      unfold first
      apply le_antisymm
      · apply Nat.find_min'
        by_cases he : m = m + n
        · exact Or.inl he
        exact Or.inr ⟨by omega, hm⟩
      · by_contra! hlt
        rcases Nat.find_spec (show ∃ i, i = m + n ∨ ∃ hi : i < m + n,
            (initial p (m + n) ⟨i, hi⟩).1 ∈ range f from ⟨m + n, Or.inl rfl⟩) with he | ⟨hi, hh⟩
        · omega
        exact Nat.find_min hex hlt hh
    let q (n) := p (m + n)
    have follow (n) : (q (n + 1)).2 ⊆ V n (initial q n) (q n) := by
      have he := hr (m + n)
      simp only [H, ite_eq_left (hall n)] at he
      have shift (a : ℕ) (ha : a = m) :
          V (m + n - a) (fun i ↦ initial p (m + n) ⟨a + i, by omega⟩) (p (m + n)) =
            V n (initial q n) (q n) := by
        subst a
        change V (m + n - m) (initial q (m + n - m)) (q n) = _
        rw [Nat.add_sub_cancel_left]
      change (p (m + n + 1)).2 ⊆ V (m + n - first (m + n) (initial p (m + n)))
        (fun i ↦ initial p (m + n) ⟨first (m + n) (initial p (m + n)) + i, by omega⟩)
        (p (m + n)) at he
      rwa [shift _ (hfirst n)] at he
    obtain ⟨z, hz, hb⟩ := hw q hall (fun n ↦ hp _) follow
    have hd : Antitone (fun n ↦ (p n).2) :=
      antitone_nat_of_succ_le fun n ↦ (hr n).trans (legal n _ _ (hp n)).2.1
    refine ⟨z, fun n ↦ hd (Nat.le_add_left n m) (hz n), fun U hU ↦ ?_⟩
    obtain ⟨n, hn⟩ := hb U hU
    exact ⟨m + n, hn⟩
  push Not at hex
  exact hz p (fun n ↦ (other _).mp (hex n)) hp fun n ↦ by
    have hstep := hr n
    simp only [H, ite_eq_right (hex n)] at hstep
    exact hstep

/-- Every legal play in a singleton space converges. -/
theorem of_subsingleton [Subsingleton X] : ConvergentlyStronglyChoquetSpace X := by
  refine ⟨fun _ _ p ↦ p.2, fun _ _ _ hp ↦ ⟨hp, Subset.rfl⟩, fun p hp _ ↦
    ⟨(p 0).1, fun n ↦ ?_, fun U hU ↦ ⟨0, fun y _ ↦ ?_⟩⟩⟩
  · exact Subsingleton.elim (p n).1 (p 0).1 ▸ mem_of_mem_nhds (hp n)
  · exact Subsingleton.elim (p 0).1 y ▸ mem_of_mem_nhds hU

/-- The new point of the open extension forms the closed piece. -/
theorem openExtension_iff :
    ConvergentlyStronglyChoquetSpace (OpenExtension X) ↔ ConvergentlyStronglyChoquetSpace X := by
  refine ⟨fun h ↦ h.of_openEmbedding OpenExtension.isOpenEmbedding_some, fun h ↦
    of_specializing_pieces OpenExtension.isOpenEmbedding_some
      (show IsEmbedding (Subtype.val : ({OpenExtension.point} : Set (OpenExtension X)) → _) from
        IsEmbedding.subtypeVal)
      ?_ ?_ h of_subsingleton⟩
  · simp [OpenExtension.range_some]
  · rintro x ⟨y, hy⟩
    change y = OpenExtension.point at hy
    subst y
    exact OpenExtension.specializes_point _

/-- The new point of the closed extension forms the open piece. -/
theorem closedExtension_iff :
    ConvergentlyStronglyChoquetSpace (ClosedExtension X) ↔ ConvergentlyStronglyChoquetSpace X := by
  refine ⟨fun h ↦ h.of_closedEmbedding ClosedExtension.isClosedEmbedding_some, fun h ↦
    of_specializing_pieces ClosedExtension.isOpen_singleton_point.isOpenEmbedding_subtypeVal
      ClosedExtension.isEmbedding_some ?_ ?_ of_subsingleton h⟩
  · simp [ClosedExtension.range_some]
  · rintro ⟨y, hy⟩ x
    change y = ClosedExtension.point at hy
    subst y
    exact ClosedExtension.point_specializes _

end TopologyByExample.ConvergentlyStronglyChoquetSpace
