/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Doubling countable ordinals

The recursion whose value at an ordinal is the supremum of the second
successors of the earlier values enumerates the even countable ordinals.
Every countable ordinal is a value of this function or the successor of one,
in exactly one way.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SouslinPair

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β ξ η z : ZFSet.{u}}

/-- One step of the doubling recursion. -/
private def doubleStep (M : Set ZFSet.{u}) [TransitiveModel M] (α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ β ∈ α, ∃ y ∈ aleph1In M, ZFSet.pair β y ∈ r ∧
    (z ∈ y ∨ z = y ∨ z = insert y y)) (aleph1In M)

/-- The even ordinal with a given index. -/
def double (M : Set ZFSet.{u}) [TransitiveModel M] (α : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (doubleStep M) α

/-- Doubling is unchanged by an extension which preserves the first uncountable ordinal. -/
theorem double_eq_of_aleph1In_eq {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : aleph1In N = aleph1In M) : double N = double M := by
  have he : doubleStep N = doubleStep M := by
    funext α r
    simp only [doubleStep, h]
  exact funext fun α ↦ by rw [double, double, he]

/-- The set of all doubling pairs. -/
def doubleGraph (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  wfRecGraph (doubleStep M) (aleph1In M)

private theorem step_mem_def : (∀ n ∈ M, ∀ r ∈ M, doubleStep M n r ∈ M) ∧
    Definable3 M (fun n r y ↦ y = doubleStep M n r) := by
  have h := sep_wfRec_mem_and_def (M := M)
    (PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 4).and
      ((PureDelta0.mem 2 0).or ((PureDelta0.eq 2 0).or (PureDelta0.isSucc 0 2))))))
    (aleph1In_mem (M := M)) [aleph1In M] (fun z hz ↦ List.mem_singleton.mp hz ▸ aleph1In_mem)
  exact h

/-- The doubling function belongs to the model. -/
theorem doubleGraph_mem : doubleGraph M ∈ M :=
  wfRecGraph_mem step_mem_def.1 step_mem_def.2 aleph1In_mem

/-- Pairs in the graph of doubling. -/
theorem mem_doubleGraph (hξ : ξ ∈ aleph1In M) :
    ZFSet.pair ξ η ∈ doubleGraph M ↔ η = double M ξ := by
  refine mem_wfRecGraph.trans ⟨?_, fun h ↦ ⟨ξ, hξ, h ▸ rfl⟩⟩
  rintro ⟨β, -, he⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rfl

private theorem mem_double_aux : z ∈ double M α ↔ z ∈ aleph1In M ∧ ∃ β ∈ α,
    double M β ∈ aleph1In M ∧ (z ∈ double M β ∨ z = double M β ∨
      z = insert (double M β) (double M β)) := by
  rw [double, wfRec_eq]
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ exists_congr fun β ↦
    and_congr_right fun hβ ↦ ⟨?_, fun ⟨h, h'⟩ ↦
      ⟨_, h, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩, h'⟩⟩)
  rintro ⟨y, hy, hr, h⟩
  obtain ⟨γ, -, he⟩ := mem_wfRecGraph.mp hr
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hy, h⟩

private theorem succ_subset (h : β ∈ aleph1In M) (hz : z ∈ β) : insert z z ⊆ β := by
  intro x hx
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact hz
  exact (isOrdinal_aleph1In.mem h).isTransitive.mem_trans hx hz

/-- Doubling maps countable ordinals to countable ordinals. -/
theorem double_mem : α ∈ aleph1In M → double M α ∈ aleph1In M := by
  have ho := isOrdinal_aleph1In (M := M)
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    intro hα
    have ha := trans aleph1In_mem hα
    have hi {β} (hβ : β ∈ α) := ih β hβ (ho.isTransitive.mem_trans hβ hα)
    let r := wfRecGraph (doubleStep M) α
    have hr : r ∈ M := wfRecGraph_mem step_mem_def.1 step_mem_def.2 ha
    have hc : IsCountableIn M (ran r) := by
      refine isCountableIn_of_hasSurjectionIn (ran_mem hr) ha ⟨r, hr, ⟨fun p hp ↦ ?_,
        fun β hβ ↦ ⟨_, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩, fun y hy ↦ ?_⟩⟩, fun y hy ↦ ?_⟩
        (isCountableIn_of_mem_aleph1In hα)
      · obtain ⟨β, hβ, rfl⟩ := mem_wfRecGraph.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hp⟩⟩
      · obtain ⟨γ, -, he⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rfl
      obtain ⟨β, hβ⟩ := mem_ran.mp hy
      obtain ⟨γ, hγ, he⟩ := mem_wfRecGraph.mp hβ
      exact ⟨β, (ZFSet.pair_inj.mp he).1 ▸ hγ, hβ⟩
    obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hr) (fun y hy ↦ by
      obtain ⟨β, hβ⟩ := mem_ran.mp hy
      obtain ⟨β', hβ', he⟩ := mem_wfRecGraph.mp hβ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hi hβ') hc
    have hb' {β} (hβ : β ∈ α) : double M β ∈ γ :=
      hb _ (mem_ran.mpr ⟨β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩⟩)
    have hs := isLimitOrdinal_aleph1In.2.2 γ hγ
    have hso := ho.mem hs
    have hsub : double M α ⊆ insert γ γ := by
      intro z hz
      obtain ⟨hz1, β, hβ, -, h⟩ := mem_double_aux.mp hz
      have hγs : double M β ∈ insert γ γ := ZFSet.mem_insert_of_mem _ (hb' hβ)
      rcases h with h | rfl | rfl
      · exact hso.isTransitive.mem_trans h hγs
      · exact hγs
      rcases (ho.mem hz1).mem_trichotomous hso with h | h | h
      · exact h
      · exact (ZFSet.mem_irrefl γ (succ_subset hγ (hb' hβ) (h ▸ ZFSet.mem_insert γ γ))).elim
      exact (ZFSet.mem_irrefl _ (succ_subset hs hγs h)).elim
    have hd : ZFSet.IsOrdinal (double M α) := by
      rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
      refine ⟨fun z hz y hy ↦ ?_, fun z hz ↦ ho.mem (mem_double_aux.mp hz).1⟩
      obtain ⟨hz1, β, hβ, hd, h⟩ := mem_double_aux.mp hz
      refine mem_double_aux.mpr ⟨ho.isTransitive.mem_trans hy hz1, β, hβ, hd, ?_⟩
      rcases h with h | rfl | rfl
      · exact Or.inl ((ho.mem hd).isTransitive.mem_trans hy h)
      · exact Or.inl hy
      exact (ZFSet.mem_insert_iff.mp hy).symm.imp_right Or.inl
    rcases hd.mem_trichotomous (ho.mem hs) with h | h | h
    · exact ho.isTransitive.mem_trans h hs
    · exact h ▸ hs
    exact (ZFSet.mem_irrefl _ (hsub h)).elim

private theorem mem_double (hα : α ∈ aleph1In M) : z ∈ double M α ↔ ∃ β ∈ α,
    (z ∈ double M β ∨ z = double M β ∨ z = insert (double M β) (double M β)) := by
  have ho := isOrdinal_aleph1In (M := M)
  rw [mem_double_aux]
  refine ⟨fun ⟨_, β, hβ, _, h⟩ ↦ ⟨β, hβ, h⟩, fun ⟨β, hβ, h⟩ ↦ ?_⟩
  have hd := double_mem (ho.isTransitive.mem_trans hβ hα)
  refine ⟨?_, β, hβ, hd, h⟩
  rcases h with h | rfl | rfl
  · exact ho.isTransitive.mem_trans h hd
  · exact hd
  exact isLimitOrdinal_aleph1In.2.2 _ hd

/-- Doubling is strictly increasing. -/
theorem double_lt (hα : α ∈ aleph1In M) (h : β ∈ α) : double M β ∈ double M α :=
  (mem_double hα).mpr ⟨β, h, Or.inr (Or.inl rfl)⟩

/-- The odd ordinal with a smaller index lies below the even one. -/
theorem succ_double_lt (hα : α ∈ aleph1In M) (h : β ∈ α) :
    insert (double M β) (double M β) ∈ double M α :=
  (mem_double hα).mpr ⟨β, h, Or.inr (Or.inr rfl)⟩

/-- Doubling is monotone. -/
theorem double_mono (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M) (h : β ⊆ α) :
    double M β ⊆ double M α := by
  have ho := isOrdinal_aleph1In (M := M)
  rcases (ho.mem hβ).mem_trichotomous (ho.mem hα) with h' | rfl | h'
  · exact (ho.mem (double_mem hα)).isTransitive _ (double_lt hα h')
  · exact fun _ h ↦ h
  exact (ZFSet.mem_irrefl _ (h h')).elim

/-- Doubling reflects inclusion. -/
theorem subset_of_double_subset (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M)
    (h : double M β ⊆ double M α) : β ⊆ α := by
  have ho := isOrdinal_aleph1In (M := M)
  rcases (ho.mem hβ).mem_trichotomous (ho.mem hα) with h' | rfl | h'
  · exact (ho.mem hα).isTransitive _ h'
  · exact fun _ h ↦ h
  exact (ZFSet.mem_irrefl _ (h (double_lt hβ h'))).elim

/-- Doubling is injective. -/
theorem double_inj (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M)
    (h : double M α = double M β) : α = β :=
  ZFSet.ext fun _ ↦ ⟨fun h' ↦ subset_of_double_subset hβ hα (h ▸ fun _ h ↦ h) h',
    fun h' ↦ subset_of_double_subset hα hβ (h ▸ fun _ h ↦ h) h'⟩

/-- Doubling a successor adds two. -/
theorem double_succ (hα : α ∈ aleph1In M) : double M (insert α α) =
    insert (insert (double M α) (double M α)) (insert (double M α) (double M α)) := by
  have hs := isLimitOrdinal_aleph1In.2.2 α hα
  ext z
  rw [mem_double hs, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff]
  constructor
  · rintro ⟨β, hβ, h⟩
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβ
    · tauto
    exact Or.inr (Or.inr ((mem_double hα).mpr ⟨β, hβ, h⟩))
  exact fun h ↦ ⟨α, ZFSet.mem_insert _ _, by tauto⟩

/-- Even and odd ordinals are distinct. -/
theorem double_ne_succ (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M) :
    double M α ≠ insert (double M β) (double M β) := by
  have ho := isOrdinal_aleph1In (M := M)
  intro h
  rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h' | rfl | h'
  · exact ZFSet.mem_asymm (double_lt hβ h') (h ▸ ZFSet.mem_insert _ _)
  · have : double M α ∈ insert (double M α) (double M α) := ZFSet.mem_insert _ _
    rw [← h] at this
    exact ZFSet.mem_irrefl _ this
  exact ZFSet.mem_irrefl _ (h ▸ succ_double_lt hα h')

/-- Every ordinal below an even one is even or odd. -/
theorem double_cases : α ∈ aleph1In M → z ∈ double M α →
    ∃ β ∈ α, z = double M β ∨ z = insert (double M β) (double M β) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    intro hα hz
    have ho := isOrdinal_aleph1In (M := M)
    obtain ⟨β, hβ, h | h⟩ := (mem_double hα).mp hz
    · obtain ⟨γ, hγ, h⟩ := ih β hβ (ho.isTransitive.mem_trans hβ hα) h
      exact ⟨γ, (ho.mem hα).isTransitive.mem_trans hγ hβ, h⟩
    exact ⟨β, hβ, h⟩

end TopologyByExample.Forcing.SouslinPair
