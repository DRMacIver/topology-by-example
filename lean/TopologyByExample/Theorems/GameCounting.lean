/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.GameBranches
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Counting paths and strategies in the branch game

The possible responses at each finite history can be coded by one subset of
a countable set. To bound an exceptional set of paths, take the ultrafilter
limit of finite labels distinguishing successively longer initial segments.
The limiting labels distinguish the paths themselves.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Cardinal Set Filter

namespace TopologyByExample.BranchGame

/-- There are continuum many binary paths. -/
theorem path_card : #Path = 𝔠 := by
  rw [Path, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]

/-- The sets of possible responses to all finite histories admit codes of size continuum. -/
theorem strategies_card : #(List Word → Set Word) ≤ 𝔠 := by
  let code (D : List Word → Set Word) : Set (List Word × Word) := {p | p.2 ∈ D p.1}
  have hi : Function.Injective code := by
    intro D E h
    funext s
    ext x
    exact iff_of_eq (congrArg (fun A : Set (List Word × Word) ↦ (s, x) ∈ A) h)
  calc
    #(List Word → Set Word) ≤ #(Set (List Word × Word)) := mk_le_of_injective hi
    _ = 2 ^ #(List Word × Word) := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- A family of finite exceptions indexed by two naturals and a finite subset
of fewer than continuum many paths cannot exhaust all paths. -/
theorem good_path (R : Set Path) (hR : #R < 𝔠) (Bad : ℕ → Finset Path → ℕ → Set Path)
    (hf : ∀ i (F : Finset Path), (↑F : Set Path) ⊆ R → ∀ n, (Bad i F n).Finite) :
    ∃ b : Path, ∀ i (F : Finset Path), (↑F : Set Path) ⊆ R → ∀ n, b ∉ Bad i F n := by
  classical
  have hfin : #(Finset R) < 𝔠 := by
    have hle : #(Finset R) ≤ #(List R) := mk_le_of_surjective List.toFinset_surjective
    exact (hle.trans (mk_list_le_max R)).trans_lt (max_lt aleph0_lt_continuum hR)
  let forget (E : Finset R) := E.map (Function.Embedding.subtype (· ∈ R))
  have sub (E : Finset R) : (↑(forget E) : Set Path) ⊆ R := by
    intro b hb
    obtain ⟨c, _, rfl⟩ := Finset.mem_map.mp hb
    exact c.property
  let A (E : Finset R) := ⋃ i, ⋃ n, Bad i (forget E) n
  have hc (E : Finset R) : (A E).Countable :=
    countable_iUnion fun i ↦ countable_iUnion fun n ↦ (hf i _ (sub E) n).countable
  have hu : #(⋃ E, A E) < 𝔠 :=
    (mk_iUnion_le A).trans_lt (mul_lt_of_lt aleph0_le_continuum hfin
      ((ciSup_le' fun E ↦ (hc E).le_aleph0).trans_lt aleph0_lt_continuum))
  have hout : ∃ b, b ∉ ⋃ E, A E := by
    by_contra h
    have hall : (univ : Set Path) ⊆ ⋃ E, A E :=
      fun b _ ↦ Classical.byContradiction fun hb ↦ h ⟨b, hb⟩
    exact hu.not_ge ((mk_univ.trans path_card).ge.trans (mk_le_mk_of_subset hall))
  obtain ⟨b, hb⟩ := hout
  refine ⟨b, fun i F hF n h ↦ hb ?_⟩
  let E := F.subtype (· ∈ R)
  have he : forget E = F := Finset.subtype_map_of_mem (fun _ hx ↦ hF hx)
  refine mem_iUnion.mpr ⟨E, mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨n, ?_⟩⟩⟩
  rw [he]
  exact h

/-- If a fixed finite set of labels distinguishes the prefixes in a family
at arbitrarily large lengths, the family itself is finite. -/
theorem finite_bad (S : Set Path) (F : Finset Path)
    (h : ∀ m : ℕ, ∃ k ≥ m, ∃ f : Path → Path, (∀ b ∈ S, f b ∈ F) ∧
      ∀ a ∈ S, ∀ b ∈ S, f a = f b → initialWord a k = initialWord b k) : S.Finite := by
  choose k hk rest using h
  choose f hf hd using rest
  let u := Ultrafilter.of (atTop : Filter ℕ)
  have label (b : S) : ∃ x : F, ∀ᶠ m in u, f m b.val = x.val := by
    apply (Ultrafilter.eventually_exists_iff (f := u)
      (P := fun (x : F) m ↦ f m b.val = x.val)).mp
    exact Eventually.of_forall fun m ↦ ⟨⟨_, hf m b.val b.property⟩, rfl⟩
  choose g hg using label
  refine Set.finite_coe_iff.mp (Finite.of_injective g ?_)
  intro a b he
  apply Subtype.ext
  funext i
  have ha := hg a
  rw [he] at ha
  have ht : ∀ᶠ m in u, i < m := (eventually_gt_atTop i).filter_mono (Ultrafilter.of_le _)
  obtain ⟨m, him, ham, hbm⟩ := (ht.and (ha.and (hg b))).exists
  have eq := hd m a.val a.property b.val b.property (ham.trans hbm.symm)
  have hp : initialWord a.val (k m) ∈ line b.val := eq.symm ▸ prefix_mem b.val (k m)
  exact hp ⟨i, him.trans_le (hk m)⟩

end TopologyByExample.BranchGame
