/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.Grid

/-!
# Choosing a sequence under countably many ultrafilter requirements

The family of requirements includes two real cuts used to isolate singleton ranks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SeqPacket

open PacketScott

variable {ι : Type} {f : Ultrafilter ι}

/-- A property of sequences that can be imposed by requiring eventual
membership in countably many given large sets. -/
def Can (f : Ultrafilter ι) (P : (ℕ → ι) → Prop) :=
  ∃ D : Set (Set ι), D.Countable ∧ (∀ A ∈ D, A ∈ f) ∧
    ∀ r, (∀ A ∈ D, ∀ᶠ n in atTop, r n ∈ A) → P r

namespace Can

variable {P Q : (ℕ → ι) → Prop}

theorem mono (hp : Can f P) (h : ∀ r, P r → Q r) : Can f Q := by
  obtain ⟨D, hc, hm, hd⟩ := hp
  exact ⟨D, hc, hm, fun r hr ↦ h _ (hd r hr)⟩

theorem always (h : ∀ r, P r) : Can f P :=
  ⟨∅, countable_empty, fun _ h ↦ h.elim, fun r _ ↦ h r⟩

theorem one {p : ι → Prop} (h : ∀ᶠ i in (f : Filter ι), p i) :
    Can f fun r ↦ ∀ᶠ n in atTop, p (r n) := by
  refine ⟨{{i | p i}}, countable_singleton _, ?_, fun r hr ↦ hr _ (mem_singleton _)⟩
  rintro _ rfl
  exact h

theorem and (hp : Can f P) (hq : Can f Q) : Can f fun r ↦ P r ∧ Q r := by
  obtain ⟨D, hc, hm, hd⟩ := hp
  obtain ⟨E, he, hn, hf⟩ := hq
  refine ⟨D ∪ E, hc.union he, fun A h ↦ h.elim (hm A) (hn A), fun r hr ↦ ?_⟩
  exact ⟨hd _ fun A h ↦ hr A (Or.inl h), hf _ fun A h ↦ hr A (Or.inr h)⟩

theorem all {α : Type} [Countable α] {p : (ℕ → ι) → α → Prop}
    (h : ∀ a, Can f fun r ↦ p r a) : Can f fun r ↦ ∀ a, p r a := by
  choose D hc hm hd using h
  refine ⟨⋃ a, D a, countable_iUnion hc, ?_, fun r hr a ↦ hd a r fun A h ↦ hr A ?_⟩
  · intro A h
    obtain ⟨a, ha⟩ := mem_iUnion.mp h
    exact hm _ _ ha
  exact mem_iUnion.mpr ⟨a, h⟩

theorem pick (h : Can f P) (T : ℕ → ι → Prop)
    (ht : ∀ n, ∀ᶠ i in (f : Filter ι), T n i) : ∃ r, (∀ n, T n (r n)) ∧ P r := by
  obtain ⟨D, hc, hm, hd⟩ := h
  obtain ⟨A, he⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have ha (k) : ∀ᶠ i in (f : Filter ι), i ∈ A k := by
    have hk : A k ∈ insert univ D := he.symm ▸ mem_range_self k
    rcases hk with hk | hk
    · exact Eventually.of_forall fun _ ↦ hk.symm ▸ mem_univ _
    exact hm _ hk
  choose r hr hr' using fun n ↦ ((ht n).and
    ((eventually_all_finite (finite_Iic n)).mpr fun k _ ↦ ha k)).exists
  refine ⟨r, hr, hd r ?_⟩
  intro B hb
  obtain ⟨k, rfl⟩ := (show B ∈ range A from he ▸ mem_insert_of_mem _ hb)
  exact (eventually_ge_atTop k).mono fun n hn ↦ hr' n k hn

end Can

/-- Every set of reals has a countable cofinal subset and, by negation,
a countable coinitial subset. -/
theorem real_cofinal (S : Set ℝ) : ∃ D ⊆ S, D.Countable ∧ ∀ x ∈ S, ∃ y ∈ D, x ≤ y := by
  let J := {q : ℚ | ∃ y ∈ S, (q : ℝ) < y}
  choose u hu ht using fun q : J ↦ q.property
  let M := {x | IsGreatest S x}
  have hm : M.Subsingleton := fun _ ha _ hb ↦ IsGreatest.unique ha hb
  refine ⟨range u ∪ M, union_subset (range_subset_iff.mpr hu) (fun _ h ↦ h.1),
    (countable_range _).union hm.countable, fun x hx ↦ ?_⟩
  by_cases h : IsGreatest S x
  · exact ⟨x, Or.inr h, le_rfl⟩
  have he : ∃ y ∈ S, x < y := by
    by_contra! hn
    exact h ⟨hx, fun _ hy ↦ hn _ hy⟩
  obtain ⟨y, hy, hxy⟩ := he
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hxy
  let i : J := ⟨q, y, hy, hq'⟩
  exact ⟨_, Or.inl (mem_range_self i), hq.le.trans (ht i).le⟩

theorem real_coinitial (S : Set ℝ) : ∃ D ⊆ S, D.Countable ∧ ∀ x ∈ S, ∃ y ∈ D, y ≤ x := by
  obtain ⟨D, hd, hc, he⟩ := real_cofinal (Neg.neg '' S)
  refine ⟨Neg.neg '' D, ?_, hc.image _, fun x hx ↦ ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, rfl⟩ := hd hy
    simpa
  obtain ⟨y, hy, h⟩ := he (-x) (mem_image_of_mem _ hx)
  exact ⟨-y, mem_image_of_mem _ hy, neg_le.mp h⟩

/-- A cut need only be a lower set. -/
abbrev Cut := {S : Set ℝ // IsLowerSet S}

theorem cut_small : #Cut ≤ 𝔠 := by
  choose D hd hc he using fun C : Cut ↦ real_cofinal C.val
  choose r hr using fun C : Cut ↦ ((hc C).image some |>.insert none).exists_eq_range
    (insert_nonempty _ _)
  have hi : Function.Injective r := by
    have aux (C B : Cut) (h : r C = r B) : C.val ⊆ B.val := by
      intro x hx
      obtain ⟨y, hy, hxy⟩ := he C x hx
      have hm : some y ∈ insert none (some '' D B) := by
        rw [hr B, ← h, ← hr C]
        exact mem_insert_of_mem _ (mem_image_of_mem _ hy)
      obtain ⟨z, hz, e⟩ := Or.resolve_left hm (by simp)
      exact B.property hxy (Option.some.inj e ▸ hd B hz)
    exact fun A B h ↦ Subtype.ext (Subset.antisymm (aux _ _ h) (aux _ _ h.symm))
  apply (mk_le_of_injective hi).trans
  exact seq_small (by simp [mk_option, mk_real, add_eq_left aleph0_le_continuum
    (one_le_aleph0.trans aleph0_le_continuum)])

/-- The membership limit of a family of cuts. -/
def cutLim (f : Ultrafilter ι) (A : ι → Cut) : Cut :=
  ⟨limSet f fun i ↦ (A i).val, fun _ _ h hx ↦
    (show ∀ᶠ i in (f : Filter ι), _ ∈ (A i).val from hx).mono fun i hi ↦ (A i).property h hi⟩

theorem cutDiag (f : Ultrafilter ι) (A : ι → Cut) :
    Can f fun r ↦ ∀ x ∉ (cutLim f A).val, ∀ᶠ n in atTop, x ∉ (A (r n)).val := by
  obtain ⟨D, hd, hc, he⟩ := real_coinitial (cutLim f A).valᶜ
  have := hc.to_subtype
  have h : Can f fun r ↦ ∀ y : D, ∀ᶠ n in atTop, y.val ∉ (A (r n)).val :=
    Can.all fun y ↦ Can.one (Ultrafilter.eventually_not.mpr (hd y.property))
  refine h.mono fun r hr x hx ↦ ?_
  obtain ⟨y, hy, hle⟩ := he x hx
  exact (hr ⟨y, hy⟩).mono fun n hn h ↦ hn ((A (r n)).property hle h)

/-- Add the entire chosen tail to the limit cut. -/
def cutTail (f : Ultrafilter ι) (A : ι → Cut) (r : ℕ → ι) (n : ℕ) : Cut :=
  ⟨(cutLim f A).val ∪ ⋃ k ≥ n, (A (r k)).val,
   (cutLim f A).property.union (isLowerSet_iUnion fun k ↦
     isLowerSet_iUnion fun _ ↦ (A (r k)).property)⟩

end TopologyByExample.SeqPacket
