/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Scott

/-!
# Complete Boolean algebras with a countable vanishing base have non-sober Scott squares

Following Xi, Shen and Zhao (*The complete Boolean algebra of regular open subsets in the real
line is not sober*, arXiv:2608.00408, preprint, Section 3), a complete Boolean algebra `B` has
the *countable vanishing-base property* (`HasCountableVanishingBase`) if there are nonzero
elements `g₀, g₁, …`, below every nonzero element of `B` some `gₙ`, and below each `gₙ` a
decreasing sequence of nonzero elements with meet `0`.

* `exists_mem_compl_mem` (their Theorem 3.3): in such an algebra, any two nonempty Scott-open sets
  `U`, `V` contain complementary elements `u ∈ U`, `uᶜ ∈ V`.
* `scottClosed_diag` (Proposition 3.4): in any complete Boolean algebra `B`, the set
  `Δ = {(p, q) | p ⊓ q = ⊥}` is Scott closed in `B × B`.
* `ordIrred_diag` (Theorem 3.5): if `B` has the vanishing-base property, `Δ` is irreducible.
* `exists_not_le_of_mem_diag` (Proposition 3.6): if `B` is nontrivial, `Δ` has no greatest
  element, so it is not the closure of a point.
* `not_isSoberSpace_of_orderIso`: hence every poset order isomorphic to `B × B`, with any
  topology satisfying the catalogue's definition of the Scott topology, is not sober.

The proofs follow the paper. In Theorem 3.3 we work with the complements `cₙ = bₙᶜ` of the
paper's sequence `bₙ`, which lie in `U` itself, so the dual Scott topology is not needed.

The arXiv version (v1) of the paper of Xi, Shen and Zhao was read directly in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

section Algebra

variable {B : Type*} [CompleteBooleanAlgebra B]

/-- The countable vanishing-base property of a complete Boolean algebra (Xi–Shen–Zhao,
Definition 3.1): a sequence `g` of nonzero elements, order dense among the nonzero elements,
with a decreasing sequence of nonzero elements below each `g n` whose meet is `⊥`. -/
def HasCountableVanishingBase (B : Type*) [CompleteBooleanAlgebra B] : Prop :=
  ∃ g : ℕ → B, (∀ n, g n ≠ ⊥) ∧ (∀ b, b ≠ ⊥ → ∃ n, g n ≤ b) ∧
    ∀ n, ∃ a : ℕ → B, Antitone a ∧ (∀ j, a j ≠ ⊥) ∧ (∀ j, a j ≤ g n) ∧ ⨅ j, a j = ⊥

/-- Meeting with a fixed element preserves least upper bounds. -/
theorem isLUB_inf_image {d : Set B} {s : B} (hs : IsLUB d s) (p : B) :
    IsLUB ((p ⊓ ·) '' d) (p ⊓ s) := by
  rw [← hs.sSup_eq, inf_sSup_eq, ← sSup_image]
  exact isLUB_sSup _

/-- One step of the recursion of Theorem 3.3: if `c` lies in a Scott-open set `U` and `a` is a
decreasing sequence with meet `⊥`, then some `c ⊓ (a j)ᶜ` lies in `U`. -/
theorem exists_inf_compl_mem {U : Set B} (hU : DirSupInacc U) {c : B} (hc : c ∈ U)
    {a : ℕ → B} (ha : Antitone a) (ha0 : ⨅ j, a j = ⊥) : ∃ j, c ⊓ (a j)ᶜ ∈ U := by
  have hmono : Monotone fun j ↦ c ⊓ (a j)ᶜ := fun i j hij ↦
    inf_le_inf_left c (compl_le_compl (ha hij))
  have hlub : IsLUB (range fun j ↦ c ⊓ (a j)ᶜ) c := by
    have hsup : (⨆ j, c ⊓ (a j)ᶜ) = c := by
      rw [← inf_iSup_eq, ← compl_iInf, ha0, compl_bot, inf_top_eq]
    have := isLUB_iSup (f := fun j ↦ c ⊓ (a j)ᶜ)
    rwa [hsup] at this
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hU (range_nonempty _) (directedOn_range.2 hmono.directed_le)
    hlub hc
  exact ⟨j, hj⟩

/-- **Xi–Shen–Zhao, Theorem 3.3.** In a complete Boolean algebra with the countable
vanishing-base property, any two nonempty Scott-open sets contain complementary elements. -/
theorem exists_mem_compl_mem (hB : HasCountableVanishingBase B) {U V : Set B}
    (hU : IsUpperSet U) (hU' : DirSupInacc U) (hUne : U.Nonempty)
    (hV : IsUpperSet V) (hV' : DirSupInacc V) (hVne : V.Nonempty) :
    ∃ u ∈ U, uᶜ ∈ V := by
  obtain ⟨g, -, hgd, ha⟩ := hB
  choose a ha_anti ha_ne ha_le ha_inf using ha
  have htopU : (⊤ : B) ∈ U := by
    obtain ⟨x, hx⟩ := hUne; exact hU le_top hx
  have htopV : (⊤ : B) ∈ V := by
    obtain ⟨x, hx⟩ := hVne; exact hV le_top hx
  have step : ∀ n, ∀ c : B, c ∈ U → ∃ j, c ⊓ (a n j)ᶜ ∈ U := fun n c hc ↦
    exists_inf_compl_mem hU' hc (ha_anti n) (ha_inf n)
  choose J hJ using step
  -- the decreasing sequence `c n` of elements of `U` (complements of the paper's `bₙ`)
  let c : ℕ → {x : B // x ∈ U} := fun n ↦ Nat.rec ⟨⊤, htopU⟩
    (fun n x ↦ ⟨x.val ⊓ (a n (J n x.val x.prop))ᶜ, hJ n x.val x.prop⟩) n
  have hc_succ : ∀ n, (c (n + 1)).val = (c n).val ⊓ (a n (J n (c n).val (c n).prop))ᶜ :=
    fun _ ↦ rfl
  have hc_anti : Antitone fun n ↦ (c n).val := antitone_nat_of_succ_le fun n ↦ by
    rw [hc_succ]; exact inf_le_left
  have hinf : ⨅ n, (c n).val = ⊥ := by
    by_contra hne
    obtain ⟨m, hm⟩ := hgd _ hne
    set j := J m (c m).val (c m).prop
    have h1 : a m j ≤ (c (m + 1)).val :=
      (ha_le m j).trans (hm.trans (iInf_le (fun n ↦ (c n).val) (m + 1)))
    have h2 : (c (m + 1)).val ≤ (a m j)ᶜ := by rw [hc_succ]; exact inf_le_right
    exact ha_ne m j (le_compl_self.1 (h1.trans h2))
  have hmono : Monotone fun n ↦ (c n).valᶜ := fun i j hij ↦ compl_le_compl (hc_anti hij)
  have hlub : IsLUB (range fun n ↦ (c n).valᶜ) ⊤ := by
    have : (⨆ n, (c n).valᶜ) = ⊤ := by rw [← compl_iInf, hinf, compl_bot]
    rw [← this]
    exact isLUB_iSup
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hV' (range_nonempty _) (directedOn_range.2 hmono.directed_le)
    hlub htopV
  exact ⟨(c n).val, (c n).prop, hn⟩

/-- The antidiagonal-type set `Δ = {(p, q) | p ⊓ q = ⊥}` of `B × B`. -/
def diag (B : Type*) [CompleteBooleanAlgebra B] : Set (B × B) := {x | x.fst ⊓ x.snd = ⊥}

theorem mem_diag {x : B × B} : x ∈ diag B ↔ x.fst ⊓ x.snd = ⊥ := Iff.rfl

theorem isLowerSet_diag : IsLowerSet (diag B) := fun _ _ hxy hy ↦
  le_bot_iff.1 ((inf_le_inf hxy.1 hxy.2).trans (le_of_eq hy))

/-- `Δ` is closed under existing directed suprema. -/
theorem dirSupClosed_diag : DirSupClosed (diag B) := by
  intro d hd hne hdir a ha
  have ha' := isLUB_prod.1 ha
  have h1 : a.fst = ⨆ x ∈ d, x.fst := by rw [← ha'.1.sSup_eq, sSup_image]
  have h2 : a.snd = ⨆ x ∈ d, x.snd := by rw [← ha'.2.sSup_eq, sSup_image]
  rw [mem_diag, h1, h2, iSup₂_inf_eq, ← le_bot_iff]
  refine iSup₂_le fun x hx ↦ ?_
  rw [inf_iSup₂_eq]
  refine iSup₂_le fun y hy ↦ ?_
  obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
  exact (inf_le_inf hxz.1 hyz.2).trans (le_of_eq (hd hz))

end Algebra

variable {B : Type} [CompleteBooleanAlgebra B]

/-- **Xi–Shen–Zhao, Proposition 3.4.** `Δ` is Scott closed in `B × B`. -/
theorem scottClosed_diag : ScottClosed (diag B) := ⟨isLowerSet_diag, dirSupClosed_diag⟩

/-- For a Scott-closed `F ⊆ B × B` and `p q : B`, the set of `t` with `(p ⊓ t, q ⊓ t) ∉ F` is
Scott open (the map `t ↦ (p ⊓ t, q ⊓ t)` is Scott continuous). -/
theorem scottOpen_preimage {F : Set (B × B)} (hF : ScottClosed F) (p q : B) :
    IsUpperSet {t : B | (p ⊓ t, q ⊓ t) ∉ F} ∧ DirSupInacc {t : B | (p ⊓ t, q ⊓ t) ∉ F} := by
  refine ⟨fun t t' htt' ht ht' ↦ ht (hF.1 ⟨inf_le_inf_left p htt', inf_le_inf_left q htt'⟩ ht'),
    ?_⟩
  intro d hne hdir s hs hsF
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  have hsub : (fun t ↦ (p ⊓ t, q ⊓ t)) '' d ⊆ F := by
    rintro _ ⟨t, ht, rfl⟩
    by_contra h
    exact (eq_empty_iff_forall_notMem.1 hempty) t ⟨ht, h⟩
  have hmono : Monotone fun t : B ↦ (p ⊓ t, q ⊓ t) := fun t t' h ↦
    ⟨inf_le_inf_left p h, inf_le_inf_left q h⟩
  have hdir' : DirectedOn (· ≤ ·) ((fun t ↦ (p ⊓ t, q ⊓ t)) '' d) :=
    hdir.mono_comp (fun _ _ h ↦ hmono h)
  have hlub : IsLUB ((fun t ↦ (p ⊓ t, q ⊓ t)) '' d) (p ⊓ s, q ⊓ s) := by
    rw [isLUB_prod, image_image, image_image]
    exact ⟨isLUB_inf_image hs p, isLUB_inf_image hs q⟩
  exact hsF (hF.2 hsub (hne.image _) hdir' hlub)

/-- **Xi–Shen–Zhao, Theorem 3.5.** If `B` has the countable vanishing-base property (through
Theorem 3.3), `Δ` is irreducible in the Scott space of `B × B`. -/
theorem ordIrred_diag (hB : HasCountableVanishingBase B) : OrdIrred (diag B) := by
  refine ⟨⟨(⊥, ⊥), inf_bot_eq ⊥⟩, fun F₁ F₂ hF₁ hF₂ hsub ↦ ?_⟩
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨hx, hy⟩ := hcon
  rw [not_subset] at hx hy
  obtain ⟨⟨p, q⟩, hpq, hx⟩ := hx
  obtain ⟨⟨r, s⟩, hrs, hy⟩ := hy
  obtain ⟨hU, hU'⟩ := scottOpen_preimage hF₁ p q
  obtain ⟨hV, hV'⟩ := scottOpen_preimage hF₂ r s
  have h1U : (⊤ : B) ∈ {t : B | (p ⊓ t, q ⊓ t) ∉ F₁} := by simpa using hx
  have h1V : (⊤ : B) ∈ {t : B | (r ⊓ t, s ⊓ t) ∉ F₂} := by simpa using hy
  obtain ⟨u, hu, hv⟩ := exists_mem_compl_mem hB hU hU' ⟨_, h1U⟩ hV hV' ⟨_, h1V⟩
  -- `z = (p ⊓ u, q ⊓ u) ⊔ (r ⊓ uᶜ, s ⊓ uᶜ)` lies in `Δ` but in neither `F₁` nor `F₂`
  set z : B × B := (p ⊓ u ⊔ r ⊓ uᶜ, q ⊓ u ⊔ s ⊓ uᶜ) with hz
  have hpq' : p ⊓ q = ⊥ := hpq
  have hrs' : r ⊓ s = ⊥ := hrs
  have hzΔ : z ∈ diag B := by
    rw [mem_diag, ← le_bot_iff]
    simp only [hz, inf_sup_left, inf_sup_right, sup_le_iff]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · calc p ⊓ u ⊓ (q ⊓ u) ≤ p ⊓ q := inf_le_inf inf_le_left inf_le_left
        _ = ⊥ := hpq'
    · calc r ⊓ uᶜ ⊓ (q ⊓ u) ≤ uᶜ ⊓ u := inf_le_inf inf_le_right inf_le_right
        _ = ⊥ := compl_inf_self u
    · calc p ⊓ u ⊓ (s ⊓ uᶜ) ≤ u ⊓ uᶜ := inf_le_inf inf_le_right inf_le_right
        _ = ⊥ := inf_compl_self u
    · calc r ⊓ uᶜ ⊓ (s ⊓ uᶜ) ≤ r ⊓ s := inf_le_inf inf_le_left inf_le_left
        _ = ⊥ := hrs'
  rcases hsub hzΔ with h | h
  · exact hu (hF₁.1 (show (p ⊓ u, q ⊓ u) ≤ z from ⟨le_sup_left, le_sup_left⟩) h)
  · exact hv (hF₂.1 (show (r ⊓ uᶜ, s ⊓ uᶜ) ≤ z from ⟨le_sup_right, le_sup_right⟩) h)

/-- **Xi–Shen–Zhao, Proposition 3.6.** If `B` is nontrivial, `Δ` has no greatest element. -/
theorem exists_not_le_of_mem_diag [Nontrivial B] :
    ∀ x ∈ diag B, ∃ y ∈ diag B, ¬ y ≤ x := by
  rintro ⟨p, q⟩ hx
  by_contra h
  push Not at h
  have h1 : ((⊤ : B), (⊥ : B)) ≤ (p, q) := h _ (by simp [mem_diag])
  have h2 : ((⊥ : B), (⊤ : B)) ≤ (p, q) := h _ (by simp [mem_diag])
  have hp : p = ⊤ := top_le_iff.1 h1.1
  have hq : q = ⊤ := top_le_iff.1 h2.2
  have hx' : p ⊓ q = ⊥ := hx
  rw [hp, hq, inf_top_eq] at hx'
  exact top_ne_bot hx'

/-- A complete Boolean algebra with the countable vanishing-base property is nontrivial. -/
theorem nontrivial_of_hasCountableVanishingBase (hB : HasCountableVanishingBase B) :
    Nontrivial B := by
  obtain ⟨g, hg, -⟩ := hB
  exact ⟨⟨g 0, ⊥, hg 0⟩⟩

/-- The Scott space of `B × B` is not sober when `B` has the countable vanishing-base
property. -/
theorem not_isSoberSpace_prod (hB : HasCountableVanishingBase B) :
    ¬ @IsSoberSpace (B × B) (scottTop (B × B)) :=
  have := nontrivial_of_hasCountableVanishingBase hB
  not_isSoberSpace_of scottClosed_diag (ordIrred_diag hB) exists_not_le_of_mem_diag

section Transfer

variable {α β : Type} [PartialOrder α] [PartialOrder β]

/-- `scottTop` satisfies the catalogue's definition of the Scott topology. -/
theorem isScottTopology_scottTop : SpmAndArxivSurveys.IsScottTopology (scottTop α) := by
  intro U
  rw [scottTop_eq]
  let _ : TopologicalSpace α := Topology.scott α univ
  have : Topology.IsScott α univ := ⟨rfl⟩
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  exact ⟨fun h ↦ ⟨fun x hx y hxy ↦ h.1 hxy hx, fun D hD hdir s hs hsU ↦ h.2 hD hdir hs hsU⟩,
    fun h ↦ ⟨fun x y hxy hx ↦ h.1 x hx y hxy, fun D hD hdir s hs hsU ↦ h.2 D hD hdir s hs hsU⟩⟩

/-- A topology satisfying the catalogue's definition of the Scott topology is `scottTop`. -/
theorem eq_scottTop_of_isScottTopology {t : TopologicalSpace α}
    (ht : SpmAndArxivSurveys.IsScottTopology t) : t = scottTop α := by
  ext U
  rw [ht U, isScottTopology_scottTop U]

/-- Scott-closed sets pull back along order isomorphisms. -/
theorem scottClosed_preimage (e : α ≃o β) {F : Set β} (hF : ScottClosed F) :
    ScottClosed (e ⁻¹' F) := by
  refine ⟨hF.1.preimage e.monotone, fun d hd hne hdir a ha ↦ ?_⟩
  exact hF.2 (image_subset_iff.2 hd) (hne.image _)
    (hdir.mono_comp fun _ _ h ↦ e.monotone h) (e.isLUB_image'.2 ha)

/-- Irreducibility (with respect to Scott-closed sets) pulls back along order isomorphisms. -/
theorem ordIrred_preimage (e : α ≃o β) {F : Set β} (hF : OrdIrred F) : OrdIrred (e ⁻¹' F) := by
  refine ⟨?_, fun F₁ F₂ h₁ h₂ hsub ↦ ?_⟩
  · obtain ⟨x, hx⟩ := hF.1
    exact ⟨e.symm x, by simpa using hx⟩
  · have hsub' : F ⊆ e.symm ⁻¹' F₁ ∪ e.symm ⁻¹' F₂ := fun x hx ↦
      hsub (show e (e.symm x) ∈ F by simpa using hx)
    rcases hF.2 _ _ (scottClosed_preimage e.symm h₁) (scottClosed_preimage e.symm h₂) hsub'
      with h | h
    · exact Or.inl fun x hx ↦ by simpa using h hx
    · exact Or.inr fun x hx ↦ by simpa using h hx

/-- **Main abstract result.** If a poset `α` is order isomorphic to `B × B` for a complete
Boolean algebra `B` with the countable vanishing-base property, no topology on `α` satisfying
the catalogue's definition of the Scott topology is sober. -/
theorem not_isSoberSpace_of_orderIso (hB : HasCountableVanishingBase B) (e : α ≃o B × B)
    {t : TopologicalSpace α} (ht : SpmAndArxivSurveys.IsScottTopology t) :
    ¬ @IsSoberSpace α t := by
  have := nontrivial_of_hasCountableVanishingBase hB
  rw [eq_scottTop_of_isScottTopology ht]
  refine not_isSoberSpace_of (scottClosed_preimage e scottClosed_diag)
    (ordIrred_preimage e (ordIrred_diag hB)) fun x hx ↦ ?_
  obtain ⟨y, hy, hyx⟩ := exists_not_le_of_mem_diag (e x) hx
  exact ⟨e.symm y, by simpa using hy, fun h ↦ hyx (by simpa using e.monotone h)⟩

end Transfer

end TopologyByExample.OpenProblems.Solutions.ScottBool
