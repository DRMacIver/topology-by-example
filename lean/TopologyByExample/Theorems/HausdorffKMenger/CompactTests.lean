/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.HausdorffKMenger.Pruning
public import TopologyByExample.Theorems.HausdorffKMenger.Tests
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.HausdorffKMenger.Histories
import Mathlib.Tactic.TypeStar

/-!
# Closed tests on a parameter space of countable π-weight

Test the compact images of the closures of relatively compact members
of a countable π-base. Enlarge the resulting relations by retaining all
tuples that cannot be refuted by a box from this π-base. The enlarged
relations and the original ones have the same interiors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff

open CountableHistories

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P]

omit [TopologicalSpace P] in
private theorem compact_of_sequential_bounds [T2Space X] (hl : CountableSubcover .compact X)
    (A : Set P) (x : P → X) (h : ∀ f : ℕ → P, (∀ i, f i ∈ A) →
      ∃ K : Set X, IsCompact K ∧ ∀ i, x (f i) ∈ K) :
    ∃ K : Set X, IsCompact K ∧ x '' A ⊆ K := by
  by_contra hn
  obtain ⟨S, hs, hc, hcov⟩ := hl.out _ (miss_cover hn)
  obtain ⟨U, hu, -⟩ := hcov ∅ isCompact_empty
  obtain ⟨e, he⟩ := hc.exists_eq_range ⟨U, hu⟩
  have hmiss (i : ℕ) : ∃ z ∈ A, x z ∉ e i := by
    obtain ⟨_, ⟨z, hz, rfl⟩, ho⟩ := (hs (he.symm ▸ mem_range_self (f := e) i)).2
    exact ⟨z, hz, fun hi ↦ ho (subset_closure hi)⟩
  choose f hf hout using hmiss
  obtain ⟨K, hk, hK⟩ := h f hf
  obtain ⟨W, hw, hkW⟩ := hcov K hk
  rw [he] at hw
  obtain ⟨n, rfl⟩ := hw
  exact hout n (hkW (hK n))

private theorem compact_pi_family [LocallyCompactSpace P] [T2Space P] [hp : CountablePiWeight P] :
    ∃ B : Set (Set P), B.Countable ∧ (∀ b ∈ B, IsOpen b ∧ b.Nonempty ∧ IsCompact (closure b)) ∧
      ∀ U : Set P, IsOpen U → U.Nonempty → ∃ b ∈ B, closure b ⊆ U := by
  obtain ⟨A, ⟨ha, hr⟩, hc⟩ := hp.out
  refine ⟨{b ∈ A | IsCompact (closure b)}, hc.mono fun _ h ↦ h.1,
    fun b h ↦ ⟨(ha _ h.1).1, (ha _ h.1).2, h.2⟩, ?_⟩
  rintro U hu ⟨p, hp⟩
  obtain ⟨K, hk, hx, hs⟩ := exists_compact_subset hu hp
  obtain ⟨b, hb, hsub⟩ := hr _ isOpen_interior ⟨p, hx⟩
  have hm := closure_minimal (hsub.trans interior_subset) hk.isClosed
  exact ⟨b, ⟨hb, hk.of_isClosed_subset isClosed_closure hm⟩, hm.trans hs⟩

private def accepted (x : P → X) (B : Set (Set P)) {n : ℕ} (D : Set (Fin n → X)) :
    Set (Fin n → P) :=
  {v | ∀ b : Fin n → Set P, (∀ i, b i ∈ B) → (∀ i, v i ∈ b i) →
    ∃ w ∈ D, ∀ i, w i ∈ x '' closure (b i)}

omit [TopologicalSpace X] in
private theorem accepted_closed (x : P → X) {B : Set (Set P)} (ho : ∀ b ∈ B, IsOpen b)
    {n : ℕ} (D : Set (Fin n → X)) : IsClosed (accepted x B D) := by
  refine isOpen_compl_iff.mp (isOpen_pi_iff'.mpr fun v hv ↦ ?_)
  change ¬ ∀ b : Fin n → Set P, (∀ i, b i ∈ B) → (∀ i, v i ∈ b i) → _ at hv
  push Not at hv
  obtain ⟨b, hb, hv, hbad⟩ := hv
  refine ⟨b, fun i ↦ ⟨ho _ (hb i), hv i⟩, fun u hu hh ↦ ?_⟩
  obtain ⟨w, hw, hw'⟩ := hh b hb fun i ↦ hu i trivial
  obtain ⟨i, hi⟩ := hbad _ hw
  exact hi (hw' i)

private theorem accepted_interior {x : P → X} (hx : Continuous x) {B : Set (Set P)}
    (hn : ∀ b ∈ B, b.Nonempty)
    (hr : ∀ U : Set P, IsOpen U → U.Nonempty → ∃ b ∈ B, closure b ⊆ U)
    {n : ℕ} {D : Set (Fin n → X)} (hd : IsClosed D) {v : Fin n → P}
    (hv : v ∈ interior (accepted x B D)) : x ∘ v ∈ D := by
  by_contra hm
  have hf : Continuous (fun u : Fin n → P ↦ x ∘ u) :=
    continuous_pi fun i ↦ hx.comp (continuous_apply i)
  obtain ⟨O, ho, hsub⟩ := isOpen_pi_iff'.mp
    (isOpen_interior.inter (hd.isOpen_compl.preimage hf)) v ⟨hv, hm⟩
  choose b hb hs using fun i ↦ hr _ (ho i).1 ⟨_, (ho i).2⟩
  choose u hu using fun i ↦ hn _ (hb i)
  have ha := interior_subset (hsub (show u ∈ univ.pi O from
    fun i _ ↦ hs i (subset_closure (hu i)))).1
  obtain ⟨w, hw, hw'⟩ := ha b hb hu
  choose y hy he using hw'
  have heq : x ∘ y = w := funext he
  exact (hsub (show y ∈ univ.pi O from fun i _ ↦ hs i (hy i))).2
    (show x ∘ y ∈ D from heq.symm ▸ hw)

/-- Every continuous parametrization by a locally compact Hausdorff space of
countable π-weight admits countably many closed tests for compact bounds. -/
theorem closed_tests [T2Space X] [LocallyCompactSpace P] [T2Space P] [CountablePiWeight P]
    (hm : Wins .compact .fin .history X) {x : P → X} (hx : Continuous x) :
    Nonempty (Tests x) := by
  classical
  obtain ⟨B, hc, hb, hr⟩ := compact_pi_family (P := P)
  let A := (fun b ↦ x '' closure b) '' B
  have ha : ∀ C ∈ A, IsCompact C := by
    rintro _ ⟨b, h, rfl⟩
    exact (hb b h).2.2.image hx
  obtain ⟨D, hd, hseq, hhit, hmono⟩ := obstacle_tests hm (hc.image _) ha
  refine ⟨⟨fun h n ↦ accepted x B (D h n),
    fun h n ↦ accepted_closed x (fun b h ↦ (hb b h).1) _, ?_, ?_⟩⟩
  · intro K hk
    obtain ⟨h, hh⟩ := hhit K hk
    refine ⟨h, fun n v hv b hm hu ↦ hh n (fun i ↦ x '' closure (b i))
      (fun i ↦ mem_image_of_mem _ (hm i)) ?_⟩
    exact fun i ↦ ⟨_, mem_image_of_mem x (subset_closure (hu i)), hv i⟩
  intro h A hA
  refine compact_of_sequential_bounds hm.selection.countable A x fun f hf ↦
    hseq h (x ∘ f) fun n ↦ ?_
  obtain ⟨m, u, hu, hs⟩ := hA n (fun i ↦ f i) (fun i ↦ hf i)
  choose e he using fun i : Fin n ↦ hs (mem_range_self i)
  have ht := accepted_interior hx (fun b h ↦ (hb b h).2.1) hr (hd h m) hu
  have heq : (x ∘ u) ∘ e = fun i : Fin n ↦ (x ∘ f) i :=
    funext fun i ↦ congrArg x (he i)
  exact heq ▸ hmono h n m e _ ht

end TopologyByExample.CoverGames.Hausdorff
