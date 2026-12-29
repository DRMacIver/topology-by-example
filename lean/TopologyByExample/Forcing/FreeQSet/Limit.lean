/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Follow

/-!
# Agreement and density at a limit stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Book

/-- A common positive stage bounding the supports of a finite family. -/
private theorem bound (hα : B.Index α) (hpos : ∅ ∈ α) (hlim : ∀ β ∈ α, insert β β ∈ α)
    {F : Set ZFSet.{u}} (hf : F.Finite) (hp : ∀ a ∈ F, a ∈ fsDomain M.carrier α) :
    ∃ δ ∈ α, ∅ ∈ δ ∧ ∀ a ∈ F, a ∈ fsDomain M.carrier δ := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    exact ⟨_, hlim _ hpos, ZFSet.mem_insert _ _, fun _ h ↦ h.elim⟩
  | @insert a F _ _ ih =>
    obtain ⟨δ, hd, hδ, hs⟩ := ih fun _ he ↦ hp _ (.inr he)
    obtain ⟨β, hb, hu, ha⟩ := exists_stage_above hα hd hlim (hp a (.inl rfl))
    refine ⟨β, hb, hu hδ, fun x hx ↦ ?_⟩
    rcases hx with rfl | hx
    · exact ha
    exact domain_mono (B.index_of_mem hα hb) (B.index_of_mem hα hd) hu (hs x hx)

variable [Finite ι] [Nonempty ι]

/-- Realise a short prefix first. The one side meeting the dense set supplies
only finitely many additional coordinates which the other sides must follow. -/
private theorem Earlier.meet (ih : Earlier B e T A α) (h : Setup B R e T A)
    (hk : Frame B e T A θ K ξ) (hα : B.Index α) (hpos : ∅ ∈ α)
    (hlim : ∀ β ∈ α, insert β β ∈ α) (hp : ∀ i, p i ∈ fsDomain M.carrier α)
    (ha : Aligned B e T A K ξ m c p) (i : ι) {D : ZFSet.{u}} (hd : D ∈ M.carrier)
    (hdense : (B.poset hα).IsDense D) :
    ∃ q, (∀ j, (B.poset hα).Le (q j) (p j)) ∧ Aligned B e T A K ξ m c q ∧
      ∃ b ∈ D, (B.poset hα).Le (q i) b := by
  obtain ⟨δ, hδ, hδ₀, hm⟩ := bound hα hpos hlim (Set.finite_range p)
    (by rintro _ ⟨j, rfl⟩; exact hp j)
  have hi := B.index_of_mem hα hδ
  have hs := B.subset_of_mem hα hδ
  have hpδ (j) := hm (p j) (Set.mem_range_self j)
  obtain ⟨G, hg, -⟩ := ih δ hδ hi hδ₀ hk m ι c p hpδ ha
  obtain ⟨H, hh, -, he⟩ := exists_extend hα hi hs (hg.generic i) (hp i)
    (by rw [restrict_eq_self_of_mem_fsDomain (B.index_mem hi) (hpδ i)]; exact hg.mem i)
  obtain ⟨a, hah, had⟩ := hh.meets_dense D hd hdense
  have har := restrict_mem_res hα hi hs hh hah
  rw [he] at har
  obtain ⟨x, hx, hx', hax, hxa⟩ := hg.refine i har
  obtain ⟨γ, hγ, hδγ, hag⟩ := exists_stage_above hα hδ hlim (hh.subset hah)
  have hj := B.index_of_mem hα hγ
  have he' := B.subset_of_mem hα hγ
  obtain ⟨q, hq, haq, hqa⟩ := ih.lift h hk hα hi hδ₀ (fun j ↦ (hg.generic j).subset (hx j))
    hax i hγ hj hδγ hag hxa
  refine ⟨q, fun j ↦ (B.poset hα).le_trans (q := x j) ?_ ?_, haq, a, had,
    (fsIter_le_iff_of_mem hα hj he' hqa.mem_left hag).mpr hqa⟩
  · exact (fsIter_le_iff_of_mem hα hj he' (hq j).mem_left (hq j).mem_right).mpr (hq j)
  · exact (fsIter_le_iff_of_mem hα hi hs (hx' j).mem_left (hpδ j)).mpr (hx' j)

/-- A test in the submodel and the current tuple are already supported on
a common shorter prefix. -/
private theorem Earlier.test (ih : Earlier B e T A α)
    (hk : Frame B e T A θ K ξ) (hα : B.Index α) (hpos : ∅ ∈ α)
    (hlim : ∀ β ∈ α, insert β β ∈ α) (hp : ∀ i, p i ∈ fsDomain M.carrier α)
    (ha : Aligned B e T A K ξ m c p) (i j : ι) (ht : t ∈ K)
    (hle : (B.poset hα).Le (p i) t) : (B.poset hα).Compat (p j) t := by
  obtain ⟨δ, hδ, hδ₀, hm⟩ := bound hα hpos hlim ((Set.finite_range p).insert t)
    (by rintro a (rfl | ⟨j, rfl⟩) <;> [exact hle.mem_right; exact hp j])
  have hi := B.index_of_mem hα hδ
  have hs := B.subset_of_mem hα hδ
  have hpδ (j) := hm (p j) (.inr (Set.mem_range_self j))
  have htδ := hm t (.inl rfl)
  obtain ⟨G, hg, -⟩ := ih δ hδ hi hδ₀ hk m ι c p hpδ ha
  have hti := (hg.generic i).upward (hg.mem i) htδ
    ((fsIter_le_iff_of_mem hα hi hs (hpδ i) htδ).mp hle)
  obtain ⟨r, hr, h₁, h₂⟩ := (hg.generic j).directed (hg.mem j) (hg.agree i j _ ht hti)
  have hr' := (hg.generic j).subset hr
  exact ⟨r, domain_mono hα hi hs hr',
    (fsIter_le_iff_of_mem hα hi hs hr' (hpδ j)).mpr h₁,
    (fsIter_le_iff_of_mem hα hi hs hr' htδ).mpr h₂⟩

/-- Agreement can be realised at a limit, without requiring the high rows
to stay out of the other extensions yet. -/
theorem Earlier.limit (ih : Earlier B e T A α) (h : Setup B R e T A)
    (hk : Frame B e T A θ K ξ) (hα : B.Index α) (hpos : ∅ ∈ α)
    (hlim : ∀ β ∈ α, insert β β ∈ α) : Weak B e T A K ξ m hα := by
  intro ι hf hn c p hp ha
  have he : Extends B e T A K ξ m c hα :=
    ⟨fun _ hx hax i _ hd ↦ ih.meet h hk hα hpos hlim hx hax i hd,
      fun _ hx hax i j _ ht ↦ ih.test hk hα hpos hlim hx hax i j ht⟩
  exact he.realise_only hp ha

/-- Simultaneous induction. At every positive stage weak realisation first
gives the extra dense requests that keep all high rows out of the other models. -/
theorem Setup.strong (h : Setup B R e T A) (hα : B.Index α) (hpos : ∅ ∈ α) :
    Strong B e T A hα := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro θ K ξ hk m ι hf hn c p hp ha
    have hw : Weak B e T A K ξ m hα := by
      by_cases hlim : ∀ β ∈ α, insert β β ∈ α
      · exact Earlier.limit ih h hk hα hpos hlim
      push Not at hlim
      obtain ⟨β, hβ, hn⟩ := hlim
      obtain rfl := eq_succ_of_notMem (B.index_ordinal hα) hβ hn
      have hu := B.index_subset hα hβ
      exact h.succ hk hu (ih _ hβ (B.index_lt hu))
    exact hw.fresh h hpos hp ha

end TopologyByExample.Forcing.FreeQSet
