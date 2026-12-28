/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.ClosureCovers

/-!
# Countability of σ-disjoint bases in H-closed spaces

Use a maximal filter containing all dense open sets to select a member of
any finite family of basic sets whose closures cover an open set. At most
one member of a disjoint family is eligible. Induction on the number of
sets then counts all indispensable members of finite covers by closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.BasisMultiplicity

variable {X : Type*} [TopologicalSpace X]

private theorem supported_ultrafilter {S : Set X} (ho : IsOpen S) (hn : S.Nonempty) :
    ∃ p : Ultrafilter X, S ∈ p ∧ ∀ U : Set X, IsOpen U → closure U ∈ p → U ∈ p := by
  let L : Filter X := {
    sets := {A | ∃ D : Set X, IsOpen D ∧ Dense D ∧ S ∩ D ⊆ A}
    univ_sets := ⟨univ, isOpen_univ, dense_univ, subset_univ _⟩
    sets_of_superset := by
      rintro A B ⟨D, hd, hD, hs⟩ h
      exact ⟨D, hd, hD, hs.trans h⟩
    inter_sets := by
      rintro A B ⟨D, hd, hD, hs⟩ ⟨E, he, hE, ht⟩
      exact ⟨D ∩ E, hd.inter he, hD.inter_of_isOpen_left hE hd, fun _ h ↦
        ⟨hs ⟨h.1, h.2.1⟩, ht ⟨h.1, h.2.2⟩⟩⟩ }
  have : NeBot L := by
    refine forall_mem_nonempty_iff_neBot.mp ?_
    rintro A ⟨D, _, hd, hs⟩
    exact (hd.inter_open_nonempty S ho hn).mono hs
  refine ⟨Ultrafilter.of L, Ultrafilter.of_le L ⟨univ, isOpen_univ, dense_univ,
    inter_subset_left⟩, fun U hu hc ↦ ?_⟩
  have hd : Dense (frontier U)ᶜ := interior_eq_empty_iff_dense_compl.mp (by
    rw [← frontier_compl]
    exact interior_frontier hu.isClosed_compl)
  have hm : (frontier U)ᶜ ∈ Ultrafilter.of L :=
    Ultrafilter.of_le L ⟨_, isClosed_frontier.isOpen_compl, hd, inter_subset_right⟩
  exact mem_of_superset (inter_mem hc hm) fun _ h ↦ by_contra fun hn ↦
    h.2 ⟨h.1, fun he ↦ hn (interior_subset he)⟩

private def Indispensable (B : Set (Set X)) (S : Set X) (n : ℕ) : Set (Set X) :=
  {U | ∃ F : Finset (Set X), F.card ≤ n ∧ (∀ V ∈ F, V ∈ B) ∧
    (∀ x ∈ S, ∃ V ∈ F, x ∈ closure V) ∧ U ∈ F ∧
      ∃ x ∈ S, ∀ V ∈ F, x ∈ closure V → V = U}

private theorem countable_indispensable {B : ℕ → Set (Set X)}
    (hd : ∀ n, (B n).PairwiseDisjoint id) (ho : ∀ U ∈ ⋃ n, B n, IsOpen U)
    {S : Set X} (hs : IsOpen S) (n : ℕ) :
    (Indispensable (⋃ n, B n) S n).Countable := by
  classical
  induction n generalizing S with
  | zero =>
    refine (countable_empty : (∅ : Set (Set X)).Countable).mono ?_
    rintro U ⟨F, hf, _, _, hu, _⟩
    exact (Nat.not_lt_of_le hf (Finset.card_pos.mpr ⟨U, hu⟩)).elim
  | succ n ih =>
    rcases S.eq_empty_or_nonempty with he | hn
    · subst S
      simp [Indispensable]
    obtain ⟨p, hp, he⟩ := supported_ultrafilter hs hn
    let T := {U ∈ ⋃ n, B n | U ∈ p}
    have ht : T.Countable := by
      have h (n) : {U ∈ B n | U ∈ p}.Subsingleton := by
        intro U hu V hv
        obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem (inter_mem hu.2 hv.2)
        exact by_contra fun hne ↦ disjoint_left.mp (hd n hu.1 hv.1 hne) hx hy
      refine (countable_iUnion fun n ↦ (h n).countable).mono ?_
      rintro U ⟨hu, hm⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hu
      exact mem_iUnion.mpr ⟨n, hn, hm⟩
    refine (ht.union (ht.biUnion fun V _ ↦
      ih (hs.sdiff (show IsClosed (closure V) from isClosed_closure)))).mono ?_
    rintro U ⟨F, hf, hb, hc, hu, x, hx, hx'⟩
    have hm : (⋃ V ∈ (F : Set (Set X)), closure V) ∈ p := by
      refine mem_of_superset hp fun y hy ↦ ?_
      obtain ⟨V, hv, hyv⟩ := hc y hy
      exact mem_iUnion₂.mpr ⟨V, hv, hyv⟩
    obtain ⟨V, hv, hpv⟩ := (Ultrafilter.finite_biUnion_mem_iff F.finite_toSet).mp hm
    have hv' : V ∈ T := ⟨hb V hv, he V (ho V (hb V hv)) hpv⟩
    by_cases heq : V = U
    · exact Or.inl (heq ▸ hv')
    right
    refine mem_biUnion hv' ⟨F.erase V, ?_, ?_, ?_, Finset.mem_erase.mpr ⟨Ne.symm heq, hu⟩,
      x, ⟨hx, fun h' ↦ heq (hx' V hv h')⟩, ?_⟩
    · rw [Finset.card_erase_of_mem hv]
      exact Nat.sub_le_iff_le_add.mpr hf
    · exact fun W hw ↦ hb W (Finset.mem_of_mem_erase hw)
    · intro y hy
      obtain ⟨W, hw, hyw⟩ := hc y hy.1
      exact ⟨W, Finset.mem_erase.mpr ⟨fun e ↦ hy.2 (e ▸ hyw), hw⟩, hyw⟩
    · exact fun W hw ↦ hx' W (Finset.mem_of_mem_erase hw)

/-- Every σ-disjoint base of an H-closed space is countable. -/
theorem countable_hClosed_basis (h : HClosedSpace X) {B : ℕ → Set (Set X)}
    (hd : ∀ n, (B n).PairwiseDisjoint id) (hb : IsTopologicalBasis (⋃ n, B n)) :
    (⋃ n, B n).Countable := by
  classical
  have := h.1
  have hi := countable_indispensable hd (fun _ hu ↦ hb.isOpen hu) isOpen_univ
  refine ((countable_iUnion hi).insert ∅).mono ?_
  intro U hu
  rcases U.eq_empty_or_nonempty with heu | ⟨p, hp⟩
  · exact Or.inl heu
  let C := {V ∈ ⋃ n, B n | V = U ∨ p ∉ closure V}
  have hc : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases he : x = p
    · exact ⟨U, ⟨hu, Or.inl rfl⟩, he.symm ▸ hp⟩
    obtain ⟨V, W, hv, hw, hx, hm, hd⟩ := t2_separation he
    obtain ⟨A, ha, hxa, hs⟩ := hb.exists_subset_of_mem_open hx hv
    refine ⟨A, ⟨ha, Or.inr fun hn ↦ ?_⟩, hxa⟩
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hn W hw hm
    exact disjoint_left.mp hd (hs hy') hy
  obtain ⟨F, hF, hfin, hcover⟩ := h.2 C (fun _ h ↦ hb.isOpen h.1) hc
  obtain ⟨V, hv, hpV⟩ := hcover p
  have huF : U ∈ F := ((hF hv).2.resolve_right (not_not.mpr hpV)) ▸ hv
  right
  refine mem_iUnion.mpr ⟨hfin.toFinset.card, hfin.toFinset, le_rfl,
    fun _ hw ↦ (hF (hfin.mem_toFinset.mp hw)).1, ?_, hfin.mem_toFinset.mpr huF, p, mem_univ _, ?_⟩
  · intro y _
    obtain ⟨A, ha, hy⟩ := hcover y
    exact ⟨A, hfin.mem_toFinset.mpr ha, hy⟩
  exact fun _ hw he ↦ (hF (hfin.mem_toFinset.mp hw)).2.resolve_right (not_not.mpr he)

/-- An H-closed space with a σ-disjoint base is second-countable. -/
theorem secondCountable_of_hClosed (h : HClosedSpace X) (k : HasSigmaDisjointBase X) :
    SecondCountableTopology X := by
  obtain ⟨B, hd, hb⟩ := k
  exact hb.secondCountableTopology (countable_hClosed_basis h hd hb)

end TopologyByExample.BasisMultiplicity
