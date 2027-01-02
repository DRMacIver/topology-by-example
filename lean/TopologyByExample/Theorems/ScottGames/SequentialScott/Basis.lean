/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SequentialScott.Chains

/-!
# Detecting open sets by two sequences

If no finite exclusion works, a filter of counterexamples gives a limiting
label. Countable upper cones let us diagonalise the entire avoidance problem.
After this selection a single increasing chain witnesses the contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SequentialScott

open He HeDcpo

variable {X U : Set HeDcpo}

/-- Given countable sets varying along an ultrafilter, find a sequence
meeting prescribed large conditions along which each point outside the
limiting set is eventually absent. -/
theorem diagonal {α β : Type} (f : Ultrafilter α) (C : α → Set β)
    (hc : ∀ r, (C r).Countable) (hn : ∀ r, (C r).Nonempty)
    (T : ℕ → α → Prop) (ht : ∀ n, ∀ᶠ r in (f : Filter α), T n r) :
    ∃ r : ℕ → α, (∀ n, T n (r n)) ∧
      ∀ b, (¬∀ᶠ i in (f : Filter α), b ∈ C i) → ∀ᶠ n in atTop, b ∉ C (r n) := by
  classical
  choose e he using fun i ↦ (hc i).exists_eq_range (hn i)
  have havoid (b : β) :
      ∀ᶠ i in (f : Filter α), (¬∀ᶠ j in (f : Filter α), b ∈ C j) → b ∉ C i := by
    by_cases h : ∀ᶠ i in (f : Filter α), b ∈ C i
    · exact Eventually.of_forall fun _ h' ↦ (h' h).elim
    exact (Ultrafilter.eventually_not.mpr h).mono fun _ hb _ ↦ hb
  have hex (n : ℕ) (F : Finset β) := ((ht n).and
    ((eventually_all_finite F.finite_toSet).mpr fun b _ ↦ havoid b)).exists
  choose pick hp ha using hex
  let row : ℕ → ℕ → Finset β := Nat.rec (fun _ ↦ ∅) fun n prev k ↦
    prev k ∪ (Finset.range k).image (e (pick n (prev n)))
  let r := fun n ↦ pick n (row n n)
  have hm (k : ℕ) : Monotone (fun n ↦ row n k) :=
    monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  refine ⟨r, fun n ↦ hp _ _, fun b h ↦ ?_⟩
  by_cases hmem : ∃ i, b ∈ C (r i)
  · obtain ⟨i, hi⟩ := hmem
    obtain ⟨j, rfl⟩ := (he _ ▸ hi : b ∈ range (e (r i)))
    filter_upwards [eventually_ge_atTop (i + 1), eventually_gt_atTop j] with n hin hjn
    apply ha n (row n n) _ _ h
    apply hm n hin
    exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hjn))
  exact Eventually.of_forall fun i hi ↦ hmem ⟨i, hi⟩

/-- If a sequence-open set contains z, finitely many principal ideals
and a strict height cut suffice to separate z from its relative complement. -/
theorem ChainOpen.basis (ho : ChainOpen X U) (sel : Selected X) {z : HeDcpo} (hz : z ∈ U) :
    ∃ s F, z ∈ W s F ∧ X ∩ W s F ⊆ U := by
  classical
  obtain ⟨s, hs, hsub⟩ := ho.lower sel hz
  by_contra! hn
  let B := {x : HeDcpo | ¬z ≤ x}
  have hex (F : Finset B) : ∃ y ∈ X, s < y.ht ∧ y ∉ U ∧ ∀ w ∈ F, ¬y ≤ w.val := by
    have hw : z ∈ W s (F.image Subtype.val) := by
      refine ⟨hs, fun w hw ↦ ?_⟩
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hw
      exact x.property
    obtain ⟨y, ⟨hy, hy', ha⟩, hout⟩ := not_subset.mp (hn s _ hw)
    exact ⟨y, hy, hy', hout, fun w h ↦ ha w (Finset.mem_image_of_mem _ h)⟩
  choose y hy ht hbad havoid using hex
  choose v hv using fun F ↦ Param.above (y F) (ht F)
  let f := Ultrafilter.of (atTop : Filter (Finset B))
  let p := Param.lim f v
  have he (x : HeDcpo) : x ∈ p.E ↔ ∀ᶠ F in (f : Filter (Finset B)), x ∈ Ici (y F) := by
    simp only [p, Param.lim_E, hv]
  have hE : p.E ⊆ Ici z := by
    intro x hx
    by_contra h
    let b : B := ⟨x, h⟩
    obtain ⟨F, hF, hF'⟩ := (((he x).mp hx).and
      ((eventually_ge_atTop ({b} : Finset B)).filter_mono (Ultrafilter.of_le _))).exists
    exact havoid F b (hF' (Finset.mem_singleton_self _)) hF
  obtain ⟨x, hx, a, hlabel⟩ := sel.label p fun _ h ↦ sel.upper (hE h) (ho.inside hz)
  have hxU : x ∈ U := by
    apply hsub x hx hlabel.height
    intro w hw
    exact ((hlabel.cone w).mp hw).imp Eq.symm fun h ↦ hE h
  let T := fun n F ↦ ∀ i, budget s i ≤ n → (v F).g i = p.g i
  have hT (n) : ∀ᶠ F in (f : Filter (Finset B)), T n F :=
    (eventually_all_finite (budget_small s n)).mpr fun i _ ↦ Param.lim_g f v i
  obtain ⟨r, hr, hr'⟩ := diagonal f (fun F ↦ Ici (y F))
    (fun F ↦ sel.cone_countable (hy F)) (fun _ ↦ nonempty_Ici) T hT
  have hh (w : HeDcpo) (hw : ¬x ≤ w) : ∀ᶠ n in atTop, ¬y (r n) ≤ w :=
    hr' w fun h ↦ hw ((hlabel.cone w).mpr (Or.inr ((he w).mpr h)))
  have chase := Chase.constant hlabel (fun n ↦ ht (r n)) (fun n ↦ v (r n))
    (fun n ↦ hv (r n)) hr hh
  obtain ⟨n, hn⟩ := chase.hits sel ho hxU (fun n ↦ hy (r n))
  exact hbad _ hn

end TopologyByExample.SequentialScott
